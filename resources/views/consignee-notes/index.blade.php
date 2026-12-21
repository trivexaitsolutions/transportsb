@extends('layouts.app')
@section('title', 'Consignee Notes | XYZ Transport')
@section('page-nav-target', '#nav-sale')

@push('styles')
<style>
.cn-page-card{background:#fff;border:1px solid #cbd5e1}.cn-input{height:40px;width:100%;border:1px solid #94a3b8;padding:0 10px;background:white;outline:0}.cn-input:focus,.cn-area:focus{border-color:#047857;box-shadow:0 0 0 2px #d1fae5}.cn-area{width:100%;border:1px solid #94a3b8;padding:9px;min-height:68px;outline:0}.cn-lbl{display:block;font-size:11px;font-weight:900;text-transform:uppercase;color:#475569;margin-bottom:4px}.cn-primary{height:40px;background:#065f46;color:white;padding:0 18px;font-size:13px;font-weight:900}.cn-outline{height:40px;border:1px solid #94a3b8;background:white;padding:0 17px;font-size:13px;font-weight:800}.cn-list{width:100%;border-collapse:collapse;font-size:13px}.cn-list th{background:#edf2f7;text-align:left;text-transform:uppercase;font-size:11px;padding:11px;border-bottom:1px solid #cbd5e1}.cn-list td{padding:11px;border-bottom:1px solid #e2e8f0}.cn-overlay{position:fixed;z-index:200;inset:0;background:#0f172a99;display:flex;align-items:center;justify-content:center;padding:16px}.cn-overlay.hidden{display:none}.cn-modal{width:min(1020px,98vw);max-height:95vh;overflow:auto;background:#fff;box-shadow:0 24px 70px #02061755}.cn-section{border:1px solid #cbd5e1;padding:15px}.cn-section-title{font-size:12px;text-transform:uppercase;font-weight:900;color:#065f46;margin-bottom:13px;border-bottom:1px solid #e2e8f0;padding-bottom:6px}
</style>
@endpush
@section('content')
<div class="app-workspace max-w-[1450px] mx-auto">
    <div class="mb-4 flex flex-wrap items-end gap-3"><div class="mr-auto"><h1 class="text-xl font-black">Consignee Notes</h1><p class="mt-1 text-sm text-slate-500">Independent LR / Consignee Copy register — not linked to Sales Order, Voucher or Billing.</p></div><button id="newNoteBtn" type="button" class="cn-primary">+ New Consignee Note</button></div>
    <form method="GET" action="{{ route('consignee-notes.index') }}" class="cn-page-card p-4 mb-4 flex flex-wrap gap-3 items-end">
        <label><span class="cn-lbl">From Date</span><input class="cn-input" name="from_date" type="date" value="{{ $from }}" required></label>
        <label><span class="cn-lbl">To Date</span><input class="cn-input" name="to_date" type="date" value="{{ $to }}" required></label>
        <label class="flex-1 min-w-[180px] max-w-[320px]"><span class="cn-lbl">Search LR Number</span><input class="cn-input" name="lr_search" maxlength="100" placeholder="e.g. 6249" value="{{ $search }}"></label>
        <button class="cn-primary">Search / Filter</button><a href="{{ route('consignee-notes.index') }}" class="cn-outline inline-flex items-center">Reset</a>
    </form>
    <div class="cn-page-card overflow-x-auto"><table class="cn-list"><thead><tr><th>Sr.</th><th>LR No.</th><th>Date</th><th>Consignor</th><th>Consignee</th><th>From → To</th><th>Truck</th><th>Payment</th><th class="text-right">Total</th><th class="text-right">Actions</th></tr></thead><tbody>
        @forelse($notes as $note)
        <tr><td>{{ ($notes->currentPage()-1)*$notes->perPage()+$loop->iteration }}</td><td class="font-black">{{ $note->lr_no }}</td><td class="whitespace-nowrap">{{ $note->note_date->format('d-m-Y') }}</td><td>{{ $note->consignor ?: '—' }}</td><td>{{ $note->consignee ?: '—' }}</td><td>{{ $note->from_location ?: '—' }} → {{ $note->to_location ?: '—' }}</td><td>{{ $note->truck_no ?: '—' }}</td><td>{{ strtoupper(str_replace('_',' ',$note->payment_status)) }}</td><td class="text-right font-bold">₹{{ number_format((float)$note->total,2) }}</td><td class="text-right whitespace-nowrap"><button class="font-bold text-blue-700 mr-3" data-edit-note="{{ $note->id }}" type="button">Edit</button><a href="{{ route('consignee-notes.print', $note) }}" target="_blank" rel="noopener" class="font-bold text-emerald-800">Print</a></td></tr>
        @empty<tr><td colspan="10" class="p-10 text-center text-slate-500">No Consignee Notes found in selected date range.</td></tr>@endforelse
    </tbody></table></div>
    <div class="mt-4">{{ $notes->links() }}</div>
</div>

<div id="noteOverlay" class="cn-overlay hidden" role="dialog" aria-modal="true" aria-labelledby="noteModalTitle"><div class="cn-modal">
    <div class="sticky top-0 z-10 flex justify-between bg-emerald-950 text-white px-5 py-3"><h2 id="noteModalTitle" class="font-black">New Consignee Note</h2><button id="noteClose" class="text-2xl" type="button">×</button></div>
    <form id="noteForm" action="{{ route('consignee-notes.store') }}" method="POST" class="p-5 space-y-4">@csrf<div id="noteMethod"></div><input type="hidden" name="_modal" value="note"><input type="hidden" name="_editing_id" id="noteEditingId">
        <div class="cn-section"><h3 class="cn-section-title">1. Lorry Receipt &amp; Branch</h3><div class="grid grid-cols-1 md:grid-cols-3 gap-3">
            <label><span class="cn-lbl">L.R. Number *</span><input class="cn-input" required name="lr_no" maxlength="100"></label>
            <label><span class="cn-lbl">Date *</span><input class="cn-input" required name="note_date" type="date"></label>
            <label><span class="cn-lbl">Branch</span><input class="cn-input" name="branch" maxlength="180"></label>
        </div></div>
        <div class="cn-section"><h3 class="cn-section-title">2. Consignor / Consignee &amp; Route</h3><div class="grid grid-cols-1 md:grid-cols-2 gap-3">
            <label><span class="cn-lbl">Consignor</span><input class="cn-input" name="consignor" maxlength="255"></label>
            <label><span class="cn-lbl">From</span><input class="cn-input" name="from_location" maxlength="180"></label>
            <label><span class="cn-lbl">Consignee</span><input class="cn-input" name="consignee" maxlength="255"></label>
            <label><span class="cn-lbl">To</span><input class="cn-input" name="to_location" maxlength="180"></label>
        </div></div>
        <div class="cn-section"><h3 class="cn-section-title">3. Goods / Charges</h3><div class="grid grid-cols-1 md:grid-cols-3 gap-3">
            <label><span class="cn-lbl">Pkts.</span><input class="cn-input" name="packages" maxlength="80"></label>
            <label><span class="cn-lbl">Weight (WT.)</span><input class="cn-input" name="weight" maxlength="80"></label>
            <label><span class="cn-lbl">Rate</span><input class="cn-input" type="number" name="rate" min="0" step="0.01"></label>
            <label class="md:col-span-3"><span class="cn-lbl">Said to Contain</span><textarea class="cn-area" name="said_to_contain" maxlength="4000"></textarea></label>
            @foreach(['freight'=>'Freight','lt_charge'=>'L.T. Charges','hamali'=>'Hamali','statistical_charges'=>'Statistical Charges','risk_charges'=>'Risk Charges','other_charges'=>'Other Charges'] as $key=>$label)
                <label><span class="cn-lbl">{{ $label }} (₹)</span><input class="cn-input cn-charge" type="number" name="{{ $key }}" min="0" step="0.01" value="0" required></label>
            @endforeach
            <label><span class="cn-lbl">Total (₹)</span><input id="noteTotal" class="cn-input" name="total" type="number" min="0" step="0.01" value="0" required></label>
            <label class="md:col-span-2"><span class="cn-lbl">Insurance (optional)</span><input class="cn-input" name="insurance" maxlength="255"></label>
        </div><p class="mt-2 text-xs text-slate-500">Total automatically calculates from Freight + L.T. + Hamali + Statistical + Risk + Other; you can adjust it if required.</p></div>
        <div class="cn-section"><h3 class="cn-section-title">4. Payment / Vehicle / Invoice</h3><div class="grid grid-cols-1 md:grid-cols-2 gap-3">
            <div class="md:col-span-2"><span class="cn-lbl">Payment Status *</span><div class="flex flex-wrap gap-6 border border-slate-200 p-3 text-sm font-bold"><label><input type="radio" name="payment_status" value="to_pay"> TO PAY</label><label><input type="radio" name="payment_status" value="to_be_billed" checked> TO BE BILLED</label><label><input type="radio" name="payment_status" value="paid"> PAID</label></div></div>
            <label><span class="cn-lbl">Chasis No.</span><input class="cn-input" name="chassis_no" maxlength="120"></label>
            <label><span class="cn-lbl">Truck No.</span><input class="cn-input" name="truck_no" maxlength="120"></label>
            <label><span class="cn-lbl">Value</span><input class="cn-input" name="declared_value" maxlength="120"></label>
            <label><span class="cn-lbl">Invoice No.</span><input class="cn-input" name="invoice_no" maxlength="120"></label>
        </div></div>
        <div class="flex justify-end flex-wrap gap-2"><button id="noteCancel" type="button" class="cn-outline">Cancel</button><button type="submit" class="cn-outline" name="print_after_save" value="0">Save Only</button><button type="submit" class="cn-primary" name="print_after_save" value="1">Save &amp; Print</button></div>
    </form>
</div></div>
@endsection

@push('scripts')
<script>
document.addEventListener('DOMContentLoaded',()=>{
    const records=@json($notes->items());
    const overlay=document.getElementById('noteOverlay'),form=document.getElementById('noteForm'),method=document.getElementById('noteMethod');
    const allFields=['lr_no','note_date','branch','consignor','consignee','from_location','to_location','packages','said_to_contain','weight','rate','freight','lt_charge','hamali','statistical_charges','risk_charges','other_charges','total','chassis_no','truck_no','declared_value','invoice_no','insurance'];
    const defaultDate=@json(now()->toDateString());
    const storeUrl=@json(route('consignee-notes.store'));
    const baseUrl=@json(url('/consignee-notes'));
    const show=(record=null)=>{
        form.reset();method.innerHTML=record?'<input type="hidden" name="_method" value="PUT">':'';
        form.action=record?baseUrl+'/'+record.id:storeUrl;
        document.getElementById('noteEditingId').value=record?.id??'';
        document.getElementById('noteModalTitle').textContent=record?'Edit Consignee Note':'New Consignee Note';
        allFields.forEach(key=>{const field=form.elements.namedItem(key);if(!field)return;const value=record?.[key];if(value!==null&&value!==undefined)field.value=key==='note_date'?String(value).slice(0,10):value;});
        if(!record)form.elements.namedItem('note_date').value=defaultDate;
        form.querySelector('[name="payment_status"][value="'+(record?.payment_status||'to_be_billed')+'"]').checked=true;
        overlay.classList.remove('hidden');form.elements.namedItem('lr_no').focus();
    };
    document.getElementById('newNoteBtn').addEventListener('click',()=>show());
    document.querySelectorAll('[data-edit-note]').forEach(btn=>btn.addEventListener('click',()=>{const record=records.find(r=>String(r.id)===btn.dataset.editNote);if(record)show(record);}));
    [document.getElementById('noteClose'),document.getElementById('noteCancel')].forEach(btn=>btn.addEventListener('click',()=>overlay.classList.add('hidden')));
    overlay.addEventListener('click',e=>{if(e.target===overlay)overlay.classList.add('hidden');});
    document.addEventListener('keydown',e=>{if(e.key==='Escape'&&!overlay.classList.contains('hidden')){e.preventDefault();e.stopImmediatePropagation();overlay.classList.add('hidden');}});
    function updateTotal(){const sum=Array.from(form.querySelectorAll('.cn-charge')).reduce((n,field)=>n+(Number(field.value)||0),0);document.getElementById('noteTotal').value=sum.toFixed(2);}
    form.querySelectorAll('.cn-charge').forEach(input=>input.addEventListener('input',updateTotal));
    @if($errors->any() && old('_modal')==='note')
        const oldEditId=@json(old('_editing_id'));
        const oldNote=records.find(x=>String(x.id)===String(oldEditId));
        show(oldNote|| (oldEditId?{id:oldEditId}:null));
        const oldFields=@json(old());
        allFields.forEach(key=>{if(Object.prototype.hasOwnProperty.call(oldFields,key) && form.elements.namedItem(key)){form.elements.namedItem(key).value=oldFields[key]??'';}});
        if(oldFields.payment_status){const x=form.querySelector('[name="payment_status"][value="'+oldFields.payment_status+'"]');if(x)x.checked=true;}
    @endif
});
</script>
@endpush
