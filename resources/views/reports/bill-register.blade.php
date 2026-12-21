@extends('layouts.app')
@section('title', 'Monthly Bill Register | XYZ Transport')
@section('page-nav-target', '#nav-reports')

@push('styles')
<style>
.report-page{padding:14px;background:#f1f5f9;min-height:calc(100vh - 56px)}
.report-card{background:#fff;border:1px solid #cbd5e1}
.report-header{display:flex;justify-content:space-between;align-items:center;gap:12px;padding:12px 15px;border-bottom:1px solid #cbd5e1}
.report-title{font-size:20px;font-weight:900}.report-sub{font-size:11px;color:#64748b;font-weight:700}
.report-toolbar{display:flex;flex-wrap:wrap;align-items:end;gap:9px;padding:12px 15px;border-bottom:1px solid #cbd5e1;background:#f8fafc}
.report-field{min-width:145px}.report-field.company{min-width:220px;flex:1;max-width:370px}
.report-field span{display:block;margin-bottom:4px;font-size:10px;font-weight:900;text-transform:uppercase;color:#475569}
.report-input{width:100%;height:36px;border:1px solid #94a3b8;background:#fff;padding:0 8px;font-size:12px;font-weight:700}
.report-input:focus{outline:2px solid #a7f3d0;border-color:#047857}
.report-btn{display:inline-flex;align-items:center;justify-content:center;height:36px;padding:0 13px;border:1px solid #94a3b8;background:white;font-weight:900;font-size:12px;white-space:nowrap}
.report-btn.primary{background:#047857;color:#fff;border-color:#047857}
.report-btn.export-pdf{border-color:#b91c1c;color:#991b1b;background:#fff7f7}
.report-btn.export-excel{border-color:#047857;color:#065f46;background:#f0fdf4}
.report-btn.export-pdf:hover,.report-btn.export-excel:hover{filter:brightness(.97)}
.report-body{padding:14px 15px 20px}.report-description{font-size:11px;color:#475569;margin:0 0 12px}
.report-group{margin-bottom:20px;break-inside:avoid-page}.group-header{display:flex;align-items:center;justify-content:space-between;gap:10px;background:#e7eef6;border:1px solid #94a3b8;padding:8px 9px;font-size:13px;font-weight:900}
.table-scroll{overflow-x:auto}.register-table{width:100%;min-width:970px;border-collapse:collapse;font-size:11px}
.register-table th,.register-table td{border:1px solid #94a3b8;padding:6px 7px;text-align:left;vertical-align:top}
.register-table th{background:#f1f5f9;font-size:10px;text-transform:uppercase;font-weight:900;white-space:nowrap}
.register-table td.money,.register-table th.money{text-align:right;white-space:nowrap;font-variant-numeric:tabular-nums}
.register-table td.money{font-weight:700}.register-table td.small{font-size:10px}
.register-table td .muted{display:block;color:#64748b;font-size:9px;font-weight:600}
.register-table .totals td{background:#eaf3ff;font-weight:900;border-top:2px solid #64748b}
.register-table .empty td{text-align:center;color:#64748b;padding:18px;font-weight:700}
.grand-summary{display:flex;flex-wrap:wrap;gap:7px;border-top:1px solid #cbd5e1;padding-top:12px}
.grand-item{flex:1 1 140px;padding:9px;border:1px solid #cbd5e1;background:#f8fafc}.grand-item small{display:block;text-transform:uppercase;color:#64748b;font-weight:900;font-size:9px}.grand-item b{font-size:14px;font-variant-numeric:tabular-nums}
.report-footnote{font-size:10px;color:#475569;margin-top:12px;line-height:1.55}
@media(max-width:700px){.report-page{padding:7px}.report-body{padding:10px}.report-field.company{max-width:none}.report-header{padding:10px}}
@media print{
@page{size:A4 landscape;margin:11mm}
body{padding:0!important;background:white!important}
.app-topbar,.report-toolbar,.report-header .actions,.report-sub,.report-description{display:none!important}
.app-main{padding:0!important}.report-page{padding:0;background:#fff;min-height:auto}.report-card{border:0}
.report-header{padding:0 0 7mm;border:0;display:block!important}.report-title{font-size:18px;text-align:center}
.report-body{padding:0}.report-group{break-inside:auto;page-break-inside:auto;margin-bottom:7mm}
.group-header{break-after:avoid-page;page-break-after:avoid}
.table-scroll{overflow:visible}.register-table{min-width:0;font-size:9px}
.register-table th,.register-table td{padding:4px 5px;word-break:normal}
.register-table thead{display:table-header-group}.register-table tr{break-inside:avoid-page;page-break-inside:avoid}
.register-table .totals{break-inside:avoid-page;page-break-inside:avoid}
.grand-summary{margin-top:4mm}.grand-item{padding:6px}
}
</style>
@endpush

@section('content')
<div class="app-workspace report-page">
  <section class="report-card">
    <div class="report-header">
      <div>
        <h1 class="report-title">Monthly Bill Register</h1>
        <div class="report-sub">Company-wise sales invoices · {{ \Carbon\Carbon::parse($fromDate)->format('d-m-Y') }} to {{ \Carbon\Carbon::parse($toDate)->format('d-m-Y') }}</div>
      </div>
      <div class="actions flex items-center gap-2">
        <button type="button" class="report-btn" onclick="window.print()">Print</button>
        <button type="button" class="report-btn" onclick="window.AppPageExit?.('#nav-reports')">×</button>
      </div>
    </div>

    <form method="GET" action="{{ route('reports.bill-register.index') }}" class="report-toolbar" id="billRegisterFilters">
      <label class="report-field">
        <span>From Date</span>
        <input class="report-input" type="date" name="from_date" value="{{ $fromDate }}" required>
      </label>
      <label class="report-field">
        <span>To Date</span>
        <input class="report-input" type="date" name="to_date" value="{{ $toDate }}" required>
      </label>
      <label class="report-field company">
        <span>Company</span>
        <select class="report-input" name="company_id">
          <option value="">All Companies</option>
          @foreach($companies as $company)
            <option value="{{ $company->id }}" @selected($selectedCompanyId === (int) $company->id)>{{ $company->name }}</option>
          @endforeach
        </select>
      </label>
      <button type="submit" class="report-btn primary">Show Report</button>
      <a class="report-btn" href="{{ route('reports.bill-register.index') }}">Last Month</a>
      <button type="submit" class="report-btn export-pdf" formaction="{{ route('reports.bill-register.pdf') }}" formmethod="GET" title="Download filtered bill register as PDF">Export PDF</button>
      <button type="submit" class="report-btn export-excel" formaction="{{ route('reports.bill-register.excel') }}" formmethod="GET" title="Download filtered bill register as Excel workbook">Export Excel</button>
    </form>

    <div class="report-body">
      <p class="report-description">The Amount column shows freight before GST. RCM is informational and is not added to the invoice amount. Records are grouped by the invoicing company.</p>

      @foreach($groups as $group)
      <section class="report-group">
        <div class="group-header">
          <span>{{ $group['name'] }}</span>
          <span>{{ $group['totals']['count'] }} bill(s)</span>
        </div>
        <div class="table-scroll">
          <table class="register-table">
            <thead>
              <tr>
                <th style="width:95px">Date</th>
                <th>Party</th>
                <th style="width:130px">Bill No.</th>
                <th class="money" style="width:112px">Amount</th>
                <th class="money" style="width:140px">CGST / SGST</th>
                <th class="money" style="width:100px">IGST</th>
                <th class="money" style="width:120px">RCM</th>
                <th style="width:165px">GST No. / Remarks</th>
              </tr>
            </thead>
            <tbody>
              @forelse($group['rows'] as $row)
              <tr>
                <td>{{ $row['date'] }}</td>
                <td><b>{{ $row['party'] }}</b></td>
                <td>{{ $row['bill_no'] }}</td>
                <td class="money">{{ number_format($row['amount'],2) }}</td>
                <td class="money">
                  @if($row['cgst'] || $row['sgst'])
                    <div>CGST {{ number_format($row['cgst'],2) }}</div>
                    <div>SGST {{ number_format($row['sgst'],2) }}</div>
                  @else
                    {{ $row['tax_mode'] === 'na' ? 'NA' : '-' }}
                  @endif
                </td>
                <td class="money">{{ $row['igst'] ? number_format($row['igst'],2) : ($row['tax_mode'] === 'na' ? 'NA' : '-') }}</td>
                <td class="money">
                  @if($row['rcm_rate'] > 0)
                    {{ number_format($row['rcm_rate'], 0) }}%
                    <span class="muted">{{ number_format($row['rcm_amount'], 2) }}</span>
                  @else
                    -
                  @endif
                </td>
                <td class="small">
                  {{ $row['gst_no'] !== '' && $row['gst_no'] !== '0' ? $row['gst_no'] : '-' }}
                  @if($row['remarks'])<span class="muted">{{ $row['remarks'] }}</span>@endif
                </td>
              </tr>
              @empty
              <tr class="empty"><td colspan="8">No bills for this company in the selected period.</td></tr>
              @endforelse
            </tbody>
            <tfoot>
              <tr class="totals">
                <td colspan="3">COMPANY TOTAL · {{ $group['totals']['count'] }} Bill(s)</td>
                <td class="money">{{ number_format($group['totals']['amount'],2) }}</td>
                <td class="money">
                  CGST {{ number_format($group['totals']['cgst'],2) }}
                  <span class="muted">SGST {{ number_format($group['totals']['sgst'],2) }}</span>
                </td>
                <td class="money">{{ number_format($group['totals']['igst'],2) }}</td>
                <td class="money">{{ number_format($group['totals']['rcm_amount'],2) }}</td>
                <td></td>
              </tr>
            </tfoot>
          </table>
        </div>
      </section>
      @endforeach

      <div class="grand-summary">
        <div class="grand-item"><small>Total Bills</small><b>{{ $grandTotals['count'] }}</b></div>
        <div class="grand-item"><small>Freight Amount</small><b>₹{{ number_format($grandTotals['amount'],2) }}</b></div>
        <div class="grand-item"><small>CGST + SGST</small><b>₹{{ number_format($grandTotals['cgst']+$grandTotals['sgst'],2) }}</b></div>
        <div class="grand-item"><small>IGST</small><b>₹{{ number_format($grandTotals['igst'],2) }}</b></div>
        <div class="grand-item"><small>RCM (Informational)</small><b>₹{{ number_format($grandTotals['rcm_amount'],2) }}</b></div>
        <div class="grand-item"><small>Total Invoice Amount</small><b>₹{{ number_format($grandTotals['invoice_total'],2) }}</b></div>
      </div>
      <div class="report-footnote">
        <b>GST classification:</b> Existing invoices store total GST only. If both GSTIN state codes are valid and different, this report shows IGST; otherwise GST defaults to <b>CGST + SGST (50% each)</b>, including when GSTIN is unavailable. This is a report-only assumption, not confirmation of the invoice's legal tax head. RCM shows the saved reverse-charge amount and is excluded from the invoice total. Company-wise totals reflect stored invoice records; cancelled invoice numbers without records cannot appear automatically.
      </div>
    </div>
  </section>
</div>
@endsection
