<?php

namespace App\Http\Controllers;

use App\Models\ConsigneeNote;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Illuminate\Validation\Rule;
use Illuminate\View\View;

class ConsigneeNoteController extends Controller
{
    public function index(Request $request): View
    {
        $today = now()->toDateString();
        $from = $request->input('from_date', now()->startOfMonth()->toDateString());
        $to = $request->input('to_date', $today);
        if (! is_string($from) || ! is_string($to) || ! $this->validDate($from) || ! $this->validDate($to) || $to < $from) {
            $from = now()->startOfMonth()->toDateString();
            $to = $today;
        }
        $search = substr(trim((string) $request->input('lr_search', '')), 0, 100);
        $notes = ConsigneeNote::query()
            ->whereBetween('note_date', [$from, $to])
            ->when($search !== '', fn ($query) => $query->where('lr_no', 'like', '%'.addcslashes($search, '%_\\').'%'))
            ->orderByDesc('note_date')->orderByDesc('id')->paginate(50)->withQueryString();

        return view('consignee-notes.index', compact('notes', 'from', 'to', 'search'));
    }

    public function store(Request $request): RedirectResponse
    {
        $data = $this->validated($request);
        $data['created_by'] = $request->user()?->id;
        $note = ConsigneeNote::query()->create($data);
        return $this->afterSave($request, $note, 'Consignee Note saved.');
    }

    public function update(Request $request, ConsigneeNote $consigneeNote): RedirectResponse
    {
        $consigneeNote->update($this->validated($request, $consigneeNote));
        return $this->afterSave($request, $consigneeNote, 'Consignee Note updated.');
    }

    private function afterSave(Request $request, ConsigneeNote $note, string $message): RedirectResponse
    {
        if ($request->input('print_after_save') === '1') {
            return redirect()->route('consignee-notes.print', ['consigneeNote' => $note->id, 'autoprint' => 1])->with('success', $message);
        }

        return redirect()->route('consignee-notes.index', ['from_date' => $note->note_date->format('Y-m-d'), 'to_date' => $note->note_date->format('Y-m-d')])->with('success', $message);
    }

    public function print(ConsigneeNote $consigneeNote): View
    {
        return view('consignee-notes.print', ['note' => $consigneeNote]);
    }

    private function validated(Request $request, ?ConsigneeNote $note = null): array
    {
        return $request->validate([
            'lr_no' => ['required', 'string', 'max:100', Rule::unique('consignee_notes', 'lr_no')->ignore($note?->id)],
            'note_date' => ['required', 'date_format:Y-m-d'],
            'branch' => ['nullable', 'string', 'max:180'],
            'consignor' => ['nullable', 'string', 'max:255'],
            'consignee' => ['nullable', 'string', 'max:255'],
            'from_location' => ['nullable', 'string', 'max:180'],
            'to_location' => ['nullable', 'string', 'max:180'],
            'packages' => ['nullable', 'string', 'max:80'],
            'said_to_contain' => ['nullable', 'string', 'max:4000'],
            'weight' => ['nullable', 'string', 'max:80'],
            'rate' => ['nullable', 'numeric', 'min:0', 'max:9999999999999.99', 'decimal:0,2'],
            'freight' => ['required', 'numeric', 'min:0', 'max:9999999999999.99', 'decimal:0,2'],
            'lt_charge' => ['required', 'numeric', 'min:0', 'max:9999999999999.99', 'decimal:0,2'],
            'hamali' => ['required', 'numeric', 'min:0', 'max:9999999999999.99', 'decimal:0,2'],
            'statistical_charges' => ['required', 'numeric', 'min:0', 'max:9999999999999.99', 'decimal:0,2'],
            'risk_charges' => ['required', 'numeric', 'min:0', 'max:9999999999999.99', 'decimal:0,2'],
            'other_charges' => ['required', 'numeric', 'min:0', 'max:9999999999999.99', 'decimal:0,2'],
            'total' => ['required', 'numeric', 'min:0', 'max:9999999999999.99', 'decimal:0,2'],
            'payment_status' => ['required', Rule::in(['to_pay', 'to_be_billed', 'paid'])],
            'chassis_no' => ['nullable', 'string', 'max:120'],
            'truck_no' => ['nullable', 'string', 'max:120'],
            'declared_value' => ['nullable', 'string', 'max:120'],
            'invoice_no' => ['nullable', 'string', 'max:120'],
            'insurance' => ['nullable', 'string', 'max:255'],
        ]);
    }

    private function validDate(string $value): bool
    {
        $date = \DateTimeImmutable::createFromFormat('!Y-m-d', $value);
        return $date !== false && $date->format('Y-m-d') === $value;
    }
}
