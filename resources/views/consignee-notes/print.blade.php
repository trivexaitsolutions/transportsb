<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>LR {{ $note->lr_no }} - Consignee Copy</title>
<style>
@page{size:A4 landscape;margin:7mm}
*{box-sizing:border-box}
body{margin:0;color:#111;background:#e2e8f0;font-family:'Arial Narrow',Arial,Helvetica,sans-serif;font-size:12px}
.toolbar{max-width:281mm;margin:15px auto 10px;display:flex;justify-content:space-between;align-items:center;gap:10px;font:13px Arial,sans-serif}.toolbar a,.toolbar button{border:1px solid #64748b;background:white;padding:10px 14px;font-weight:bold;cursor:pointer;text-decoration:none;color:#0f172a}.toolbar button{background:#065f46;color:white;border-color:#065f46}
.sheet{width:281mm;min-height:190mm;margin:auto;background:#fff;padding:2.5mm 3mm 2mm;box-shadow:0 5px 20px #33415533;overflow:hidden}
.headline{height:16mm;display:grid;grid-template-columns:23% 57% 20%;align-items:start;gap:0}
.lr-header{padding:6mm 0 0 4mm;font-weight:700;line-height:2.2}.lr-header span{font-size:19px;font-weight:900;letter-spacing:1px;margin-left:4mm}
.identity{text-align:center;white-space:nowrap}.identity h1{font-size:32px;font-weight:1000;letter-spacing:-.5px;line-height:1;margin:0}.identity strong{font-size:13px;letter-spacing:.6px}.identity p{font-size:11px;font-weight:800;margin:0}.mobile{text-align:center;font-weight:900;font-size:15px;padding:3mm 0 0 0;white-space:nowrap}
.top-row{height:43mm;display:grid;grid-template-columns:28% 38% 34%;gap:0;padding:1mm 1mm 0}
.caution{padding:2mm 6mm 1mm 3mm;line-height:1.28}.caution strong{display:block;text-align:center;font-size:13px;margin-bottom:2mm}.caution p{font-weight:600;letter-spacing:.05px;margin:0;font-size:12px}
.top-middle{display:flex;flex-direction:column;align-items:stretch;padding:0 4mm 0 2mm}.branch{height:11mm;display:flex;align-items:center;gap:2mm;font-size:14px}.branch .fill{border-bottom:1px solid #111;flex:1;min-height:7mm;padding-left:2mm;align-content:center}.copy-label{border-top:1px solid #222;border-bottom:1px solid #222;text-align:center;font-size:15px;font-weight:900;padding:2.2mm 0;margin:1mm 0;letter-spacing:.2px}.risk-label{text-align:center;font-size:14px;font-weight:900;padding:2mm 0;border-bottom:1px solid #111}.insurance-label{text-align:center;font-size:14px;font-weight:900;padding:2.5mm 0;white-space:nowrap;overflow:hidden;text-overflow:ellipsis}
.notice{margin:0 2mm 1mm 1mm;border:1px solid #111;padding:1.2mm 1.8mm;height:39mm;overflow:hidden}.notice strong{display:block;text-align:center;font-size:12px}.notice p{margin:1mm 0 0;text-align:justify;font-weight:700;font-stretch:condensed;font-size:9.8px;line-height:1.12}
.party-lines{height:27mm;display:grid;grid-template-rows:repeat(2,1fr);border-bottom:1px solid #111}.party-row{display:grid;grid-template-columns:64% 36%;border-bottom:1px solid #111;min-height:0}.party-row:last-child{border-bottom:0}.party-cell{position:relative;padding:1.4mm 2mm 1mm 2mm;font-size:12px;display:flex;align-items:center;gap:2mm;min-width:0}.party-cell+.party-cell{border-left:1px solid #111}.party-cell b{font-weight:900;white-space:nowrap}.party-cell .text{font-weight:700;font-size:12px;overflow-wrap:anywhere;line-height:1.15}
.cargo{height:77mm;padding-top:2mm}.cargo table{width:100%;height:100%;border-collapse:collapse;table-layout:fixed}.cargo td,.cargo th{border:1px solid #111}.cargo th{height:8mm;font-weight:900;text-align:center;font-size:14px;padding:1mm}.cargo .package{width:6%}.cargo .goods{width:53%}.cargo .weight{width:7%}.cargo .rate{width:10%}.cargo .freight{width:24%}.cargo td{vertical-align:top;padding:1.5mm;font-size:14px;font-weight:700}.cargo .main-cell{white-space:pre-line;overflow-wrap:anywhere}.cargo .side{padding:0!important}.surcharge-table{width:100%;height:100%;border-collapse:collapse;table-layout:fixed}.surcharge-table td{border:0;border-bottom:1px solid #111!important;font-size:12px;font-weight:900;padding:0 2mm;vertical-align:middle;height:7.8mm}.surcharge-table tr:last-child td{border-bottom:0!important}.surcharge-table td.num{text-align:right;font-size:13px}.surcharge-table td.total{font-size:14px}
.payment-row{height:8mm;display:grid;grid-template-columns:23% 25% 52%;border:1px solid #111;border-top:0;font-size:14px;font-weight:900;align-items:center}.payment-row div{padding-left:2mm}.selected-check{font-weight:900;border:1px solid #111;display:inline-block;width:4mm;height:4mm;text-align:center;font-size:12px;line-height:3mm;margin-left:2mm}
.bottom{height:21mm;display:grid;grid-template-columns:40% 60%;border:1px solid #111;border-top:0}.bottom .line{display:flex;border-bottom:1px solid #111;height:50%;align-items:center;font-size:13px}.bottom .line:last-child{border-bottom:0}.bottom b{padding:0 2mm;min-width:30mm;white-space:nowrap}.bottom .bottom-left{border-right:1px solid #111}.bottom .bottom-left .line span,.bottom .bottom-right .line span{flex:1;overflow-wrap:anywhere}.bottom .bottom-right b{border-right:1px solid #111;margin-right:2mm;min-height:100%;display:flex;align-items:center}
.signature{height:8mm;text-align:right;padding-top:2mm;font-size:14px;font-weight:1000}
@media print{html,body{background:white;margin:0;padding:0}.toolbar{display:none!important}.sheet{width:281mm;height:190mm;min-height:190mm;box-shadow:none;margin:0;padding:2.5mm 3mm 2mm;break-inside:avoid;page-break-inside:avoid}*{-webkit-print-color-adjust:exact;print-color-adjust:exact}}
@media screen and (max-width:1100px){body{overflow-x:auto}.sheet,.toolbar{margin-left:10px;margin-right:10px}}
</style>
</head>
<body>
<div class="toolbar"><div><a href="{{ route('consignee-notes.index', ['from_date' => $note->note_date->format('Y-m-d'), 'to_date' => $note->note_date->format('Y-m-d')]) }}">← Back to Consignee Notes</a><span style="margin-left:10px">LR {{ $note->lr_no }} · {{ $note->note_date->format('d-m-Y') }}</span></div><button type="button" onclick="window.print()">Print Consignee Copy</button></div>
<div class="sheet">
    <div class="headline">
        <div class="lr-header">L. R. No. <span>{{ $note->lr_no }}</span><div style="font-size:12px;font-weight:700;margin-top:1mm">Date <u style="display:inline-block;min-width:25mm;text-align:center">{{ $note->note_date->format('d-m-Y') }}</u></div></div>
        <div class="identity"><h1>BOMBAY GOODS TRANSPORT CO.</h1><strong>610, Aditya Bunglow, Kher Section, Ambarnath</strong><p>GST NO. : 27ADJPC3001F2Z8</p></div>
        <div class="mobile">Mob. 9325393615</div>
    </div>
    <div class="top-row">
        <div class="caution"><strong>CAUTION</strong><p>This Consignment will not be detained diverted re-routed or re-booked without consignee Banks written permission.<br>Will be delivered at the destination</p></div>
        <div class="top-middle">
            <div class="branch"><b>Branch</b><span class="fill">{{ $note->branch }}</span></div>
            <div class="copy-label">CONSIGNEE COPY</div>
            <div class="risk-label">AT OWNER'S / CARRIER'S RISK</div>
            <div class="insurance-label">INSURANCE @if($note->insurance)<span style="font-size:10px"> : {{ $note->insurance }}</span>@endif</div>
        </div>
        <div class="notice"><strong>NOTICE</strong><p>The Consignments covered by this set of special lorry Receipt form shall be stored at the destination under the control of the Transport Operator and shall be delivered to or to the order of the consignee Bank Whose name is mentioned in the lorry Receipt. It will under no circumstances be delivered to any one without the written authority from the Consignee Bank or its order endorsed on the consignee copy or on a separate Letter authority.</p></div>
    </div>
    <div class="party-lines">
        <div class="party-row"><div class="party-cell"><b>Consignor</b><span class="text">{{ $note->consignor }}</span></div><div class="party-cell"><b>From</b><span class="text">{{ $note->from_location }}</span></div></div>
        <div class="party-row"><div class="party-cell"><b>Consignee</b><span class="text">{{ $note->consignee }}</span></div><div class="party-cell"><b>To</b><span class="text">{{ $note->to_location }}</span></div></div>
    </div>
    <div class="cargo"><table><colgroup><col class="package"><col class="goods"><col class="weight"><col class="rate"><col class="freight"></colgroup><thead><tr><th>Pkts.</th><th>Said to Contain</th><th>WT.</th><th>Rate</th><th>Freight</th></tr></thead><tbody><tr><td class="main-cell">{{ $note->packages }}</td><td class="main-cell">{{ $note->said_to_contain }}</td><td class="main-cell">{{ $note->weight }}</td><td class="main-cell" style="text-align:right">{{ $note->rate !== null ? number_format((float)$note->rate,2) : '' }}</td><td class="side"><table class="surcharge-table"><tbody>
        <tr><td>Freight</td><td class="num">{{ (float)$note->freight ? number_format((float)$note->freight,2) : '' }}</td></tr>
        <tr><td>L.T.</td><td class="num">{{ (float)$note->lt_charge ? number_format((float)$note->lt_charge,2) : '' }}</td></tr>
        <tr><td>Hamali</td><td class="num">{{ (float)$note->hamali ? number_format((float)$note->hamali,2) : '' }}</td></tr>
        <tr><td>Statistical<br>Charges</td><td class="num">{{ (float)$note->statistical_charges ? number_format((float)$note->statistical_charges,2) : '' }}</td></tr>
        <tr><td>Risk<br>Charges</td><td class="num">{{ (float)$note->risk_charges ? number_format((float)$note->risk_charges,2) : '' }}</td></tr>
        <tr><td>Other</td><td class="num">{{ (float)$note->other_charges ? number_format((float)$note->other_charges,2) : '' }}</td></tr>
        <tr><td class="total">Total</td><td class="num total">{{ number_format((float)$note->total,2) }}</td></tr>
    </tbody></table></td></tr></tbody></table></div>
    <div class="payment-row"><div>TO PAY <span class="selected-check">{{ $note->payment_status==='to_pay' ? '✓' : '' }}</span></div><div>TO BE BILLED <span class="selected-check">{{ $note->payment_status==='to_be_billed' ? '✓' : '' }}</span></div><div>PAID <span class="selected-check">{{ $note->payment_status==='paid' ? '✓' : '' }}</span></div></div>
    <div class="bottom"><div class="bottom-left"><div class="line"><b>Chasis No.</b><span>{{ $note->chassis_no }}</span></div><div class="line"><b>Value</b><span>{{ $note->declared_value }}</span></div></div><div class="bottom-right"><div class="line"><b>Truck No.</b><span>{{ $note->truck_no }}</span></div><div class="line"><b>Invoice No.</b><span>{{ $note->invoice_no }}</span></div></div></div>
    <div class="signature">For BOMBAY GOODS TRANSPORT CO.</div>
</div>
@if(request()->boolean('autoprint'))
<script>window.addEventListener('load', () => window.print());</script>
@endif
</body>
</html>
