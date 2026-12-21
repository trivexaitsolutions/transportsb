<?php

namespace App\Http\Controllers;

use App\Support\BillRegisterPdf;
use App\Support\BillRegisterExcel;
use App\Models\Company;
use App\Models\InvoiceBatch;
use Illuminate\Http\Request;
use Illuminate\View\View;
use Illuminate\Http\Response;
use Illuminate\Validation\ValidationException;

class BillRegisterController extends Controller
{
    public function index(Request $request): View
    {
        return view('reports.bill-register', $this->reportData($request));
    }

    public function exportPdf(Request $request, BillRegisterPdf $exporter): Response
    {
        $data = $this->reportData($request);
        $content = $exporter->render($data);
        return $this->downloadResponse($content, 'pdf', 'application/pdf', $data);
    }

    public function exportExcel(Request $request, BillRegisterExcel $exporter): Response
    {
        $data = $this->reportData($request);
        $content = $exporter->render($data);
        return $this->downloadResponse($content, 'xlsx',
            'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet', $data);
    }

    private function downloadResponse(string $content, string $extension, string $mime, array $data): Response
    {
        $filename = 'monthly-bill-register-'.$data['fromDate'].'_to_'.$data['toDate'].'.'.$extension;
        return response($content, 200, [
            'Content-Type' => $mime,
            'Content-Disposition' => 'attachment; filename="'.$filename.'"',
            'Content-Length' => (string) strlen($content),
            'Cache-Control' => 'private, no-store, max-age=0',
            'X-Content-Type-Options' => 'nosniff',
        ]);
    }

    private function reportData(Request $request): array
    {
        $filters = $request->validate([
            'from_date' => ['nullable', 'date_format:Y-m-d'],
            'to_date' => ['nullable', 'date_format:Y-m-d'],
            'company_id' => ['nullable', 'integer', 'exists:companies,id'],
        ]);

        $fromDate = $filters['from_date'] ?? now()->subMonthNoOverflow()->startOfMonth()->toDateString();
        $toDate = $filters['to_date'] ?? now()->subMonthNoOverflow()->endOfMonth()->toDateString();
        if ($fromDate > $toDate) {
            throw ValidationException::withMessages(['from_date' => 'From Date cannot be after To Date.']);
        }
        $selectedCompanyId = isset($filters['company_id']) ? (int) $filters['company_id'] : null;

        $companies = Company::query()->orderBy('name')->get(['id', 'name', 'gst_no']);
        $invoices = InvoiceBatch::query()
            ->with(['customer:id,name,gst_no', 'company:id,name,gst_no'])
            ->whereBetween('invoice_date', [$fromDate, $toDate])
            ->when($selectedCompanyId, fn ($query) => $query->where('company_id', $selectedCompanyId))
            ->orderBy('company_id')
            ->orderBy('invoice_date')
            ->orderBy('id')
            ->get(['id', 'company_id', 'customer_id', 'bill_no', 'invoice_date', 'customer_freight',
                'other_charges', 'total_amount', 'tax_mode', 'gst_amount', 'gst_rate', 'rcm_rate', 'rcm_amount', 'remarks']);

        $byCompany = $invoices->groupBy('company_id');
        $groups = collect();
        foreach ($companies as $company) {
            if ($selectedCompanyId !== null && $selectedCompanyId !== (int) $company->id) continue;
            $rows = ($byCompany->get($company->id) ?? collect())
                ->map(fn ($invoice) => $this->reportRow($invoice, $company->gst_no));
            $groups->push([
                'name' => $company->name,
                'rows' => $rows,
                'totals' => $this->totals($rows),
            ]);
        }

        // Do not silently lose historical invoices whose Company link is empty.
        if ($selectedCompanyId === null) {
            $unassigned = ($byCompany->get('') ?? $byCompany->get(0) ?? collect())
                ->map(fn ($invoice) => $this->reportRow($invoice, null));
            if ($unassigned->isNotEmpty()) {
                $groups->push(['name' => 'Company Not Assigned', 'rows' => $unassigned, 'totals' => $this->totals($unassigned)]);
            }
        }

        $allRows = $groups->flatMap(fn ($group) => $group['rows']);
        return [
            'companies' => $companies,
            'selectedCompanyId' => $selectedCompanyId,
            'fromDate' => $fromDate,
            'toDate' => $toDate,
            'groups' => $groups,
            'grandTotals' => $this->totals($allRows),
        ];
    }

    private function reportRow(InvoiceBatch $invoice, ?string $companyGstNo): array
    {
        $gst = round((float) $invoice->gst_amount, 2);
        $mode = strtolower((string) $invoice->tax_mode);
        $cgst = 0.0;
        $sgst = 0.0;
        $igst = 0.0;

        // The invoice stores total GST, without a separate tax-head field.
        // When both valid GSTIN state codes are known, different states imply
        // IGST; otherwise (same state OR missing/invalid GSTIN), this REPORT
        // defaults to CGST + SGST, half each. It does not change saved invoices.
        if ($gst > 0 && in_array($mode, ['gst', 'hiring'], true)) {
            $companyState = $this->gstState($companyGstNo);
            $customerState = $this->gstState($invoice->customer?->gst_no);
            if ($companyState !== null && $customerState !== null && $companyState !== $customerState) {
                $igst = $gst;
            } else {
                $cgst = round($gst / 2, 2);
                $sgst = round($gst - $cgst, 2);
            }
        }

        return [
            'id' => $invoice->id,
            'date' => $invoice->invoice_date->format('d-m-Y'),
            'party' => $invoice->customer?->name ?? 'Customer Not Found',
            'bill_no' => $invoice->bill_no,
            'amount' => round((float) $invoice->customer_freight, 2),
            'other_charges' => round((float) $invoice->other_charges, 2),
            'invoice_total' => round((float) $invoice->total_amount, 2),
            'cgst' => $cgst,
            'sgst' => $sgst,
            'igst' => $igst,
            'rcm_rate' => $mode === 'rcm' ? (float) $invoice->rcm_rate : 0.0,
            'rcm_amount' => $mode === 'rcm' ? round((float) $invoice->rcm_amount, 2) : 0.0,
            'tax_mode' => $mode,
            'gst_no' => trim((string) ($invoice->customer?->gst_no ?? '')),
            'remarks' => $invoice->remarks,
        ];
    }

    private function gstState(?string $gstin): ?string
    {
        $gstin = strtoupper(trim((string) $gstin));
        return preg_match('/^[0-9]{2}[A-Z0-9]{13}$/', $gstin) ? substr($gstin, 0, 2) : null;
    }

    private function totals($rows): array
    {
        $total = ['count' => $rows->count()];
        foreach (['amount', 'other_charges', 'invoice_total', 'cgst', 'sgst', 'igst', 'rcm_amount'] as $field) {
            $total[$field] = round($rows->sum($field), 2);
        }
        return $total;
    }
}
