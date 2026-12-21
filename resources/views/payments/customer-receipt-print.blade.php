<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Customer Receipt - {{ $customer?->name ?: 'Customer' }}</title>
@php
    $topMargin = max(0, (float) ($printSettings->letterhead_top_margin_mm ?? 0));
    $companyName = trim((string) ($company?->name ?? 'COMPANY NOT AVAILABLE'));
    $companyGst = strtoupper(trim((string) ($company?->gst_no ?? '')));
    $companyAddress = trim((string) ($company?->address ?? ''));
    $gross = round((float) $payment->amount, 2);
    $tdsPercent = round((float) ($payment->tds_percent ?? 0), 2);
    $tdsAmount = round((float) ($payment->tds_amount ?? 0), 2);
    $net = round((float) ($payment->net_amount ?? $payment->amount), 2);
    $receiptNo = 'CR-'.str_pad((string) $payment->id, 6, '0', STR_PAD_LEFT);
    $againstBill = ($payment->payment_type ?? 'on_account') === 'against_bill';
    $amountWords = number_format($net, 2).' Rupees Only';
    if (class_exists('NumberFormatter')) {
        try {
            $fmt = new NumberFormatter('en_IN', NumberFormatter::SPELLOUT);
            $whole = (int) floor($net);
            $paise = (int) round(($net - $whole) * 100);
            $amountWords = ucwords($fmt->format($whole)).' Rupees'.($paise ? ' and '.ucwords($fmt->format($paise)).' Paise' : '').' Only';
        } catch (Throwable $e) {}
    }
@endphp
<style>
*{box-sizing:border-box}
body{font-family:Arial,Helvetica,sans-serif;margin:0;background:#d1d5db;color:#111;font-size:12px}
.paper{width:210mm;min-height:297mm;margin:0 auto;background:#fff;padding:9mm 7mm 9mm 18mm}
.center{text-align:center}.right{text-align:right}.bold{font-weight:900}.muted{color:#475569}
.uploaded-letterhead{text-align:center;margin-bottom:3mm}.uploaded-letterhead img{display:block;width:100%;max-height:50mm;object-fit:contain}
.company-name{font-size:24px;font-weight:900}.company-meta{font-size:10px;font-weight:700;margin-top:3px;white-space:pre-line}.rule{border-top:2px solid #111;margin:7px 0}
.receipt-title{font-size:18px;font-weight:900;text-decoration:underline;margin:9px 0 10px}
.receipt-meta{display:grid;grid-template-columns:1fr 1fr;border:1px solid #111}.receipt-meta>div{padding:8px 9px}.receipt-meta>div+div{border-left:1px solid #111}.line{display:flex;gap:7px;margin:5px 0;line-height:1.35}.label{font-weight:900;min-width:115px}
.customer-box{border:1px solid #111;border-top:0;padding:9px;line-height:1.45}.customer-name{font-size:15px;font-weight:900}.customer-address{white-space:pre-line;margin-top:3px}
.details{width:100%;border-collapse:collapse;margin-top:10px}.details th,.details td{border:1px solid #111;padding:7px}.details th{width:36%;text-align:left;background:#f3f4f6;font-size:10px;text-transform:uppercase}.details td{font-weight:800}.money{text-align:right;white-space:nowrap}.net-row th,.net-row td{font-size:14px;font-weight:900;background:#f8fafc}.words{border:1px solid #111;border-top:0;padding:8px;font-weight:900}
.note{margin-top:10px;border:1px solid #111;padding:8px;min-height:44px}.signature{display:flex;justify-content:flex-end;margin-top:28px}.signature-box{width:62mm;text-align:center}.signature-space{height:24mm}.footer{margin-top:10px;padding-top:6px;border-top:1px solid #cbd5e1;font-size:9px;color:#475569}
@media print{
html,body{width:100%;margin:0;padding:0;background:#fff}
body{padding-left:18mm;padding-right:7mm}
.paper{width:100%;max-width:none;min-height:auto;margin:0;padding:0}
.letterhead-spacer{display:none!important}
.receipt-meta,.customer-box,.details,.note,.signature{break-inside:avoid-page;page-break-inside:avoid}
@page{size:A4 portrait;margin:{{ $topMargin > 0 ? $topMargin + 7 : 7 }}mm 0 7mm 0}
}
</style>
</head>
<body>
<div class="paper">
    @if(!empty($printSettings->letterhead_image))
        <div class="uploaded-letterhead"><img src="{{ asset($printSettings->letterhead_image) }}" alt="Letterhead"></div>
    @endif

    @if($topMargin > 0)
        <div class="letterhead-spacer" style="height:{{ $topMargin }}mm"></div>
    @endif

    @if($topMargin <= 0)
        <div class="center">
            <div class="company-name">{{ $companyName }}</div>
            @if($companyAddress)<div class="company-meta">{{ $companyAddress }}</div>@endif
            @if($companyGst)<div class="company-meta">GSTIN: {{ $companyGst }}</div>@endif
        </div>
        <div class="rule"></div>
    @endif

    <div class="receipt-title center">CUSTOMER RECEIPT</div>

    <div class="receipt-meta">
        <div>
            <div class="line"><span class="label">RECEIPT NO.</span><span class="bold">{{ $receiptNo }}</span></div>
            <div class="line"><span class="label">RECEIPT DATE</span><span class="bold">{{ $payment->payment_date?->format('d-m-Y') ?: '-' }}</span></div>
            <div class="line"><span class="label">PAYMENT AGAINST</span><span class="bold">{{ $againstBill ? 'AGAINST BILL' : 'ON ACCOUNT' }}</span></div>
        </div>
        <div>
            <div class="line"><span class="label">BILL NO.</span><span class="bold">{{ $againstBill ? ($payment->invoiceBatch?->bill_no ?: '-') : '-' }}</span></div>
            <div class="line"><span class="label">MODE</span><span class="bold">{{ $payment->payment_mode ?: '-' }}</span></div>
            <div class="line"><span class="label">REFERENCE</span><span class="bold">{{ $payment->reference ?: '-' }}</span></div>
        </div>
    </div>

    <div class="customer-box">
        <div class="muted bold">RECEIVED FROM</div>
        <div class="customer-name">{{ $customer?->name ?: '-' }} @if($customer?->code)<span class="muted">({{ $customer->code }})</span>@endif</div>
        @if($customer?->address)<div class="customer-address">{{ $customer->address }}</div>@endif
        @if($customer?->gst_no)<div><b>GSTIN:</b> {{ $customer->gst_no }}</div>@endif
        @if($customer?->phone)<div><b>Phone:</b> {{ $customer->phone }}</div>@endif
    </div>

    <table class="details">
        <tr><th>Company</th><td>{{ $company?->name ?: 'Company not available' }}</td></tr>
        <tr><th>Gross Receipt Amount</th><td class="money">₹{{ number_format($gross,2) }}</td></tr>
        <tr><th>TDS @ {{ rtrim(rtrim(number_format($tdsPercent,2,'.',''),'0'),'.') }}%</th><td class="money">₹{{ number_format($tdsAmount,2) }}</td></tr>
        <tr class="net-row"><th>Net Receipt</th><td class="money">₹{{ number_format($net,2) }}</td></tr>
        <tr><th>Bank</th><td>{{ $payment->bank ? $payment->bank->name : 'Cash / No Bank' }}</td></tr>
        @if(strtolower((string)$payment->payment_mode) === 'cheque')
            <tr><th>Cheque Status</th><td>{{ strtoupper((string)($payment->cheque_status ?: 'deposited')) }}</td></tr>
        @endif
    </table>
    <div class="words">Net Amount in Words: {{ $amountWords }}</div>

    @if($payment->remarks)
        <div class="note"><b>Remarks:</b> {{ $payment->remarks }}</div>
    @endif

    <div class="signature">
        <div class="signature-box">
            <div class="bold">For {{ $companyName }}</div>
            <div class="signature-space"></div>
            <div class="bold">Authorised Signatory</div>
        </div>
    </div>

    <div class="footer">This receipt acknowledges the recorded customer payment. Gross amount is used for customer/bill settlement; Net Receipt is the actual amount received after TDS, where applicable.</div>
</div>
</body>
</html>
