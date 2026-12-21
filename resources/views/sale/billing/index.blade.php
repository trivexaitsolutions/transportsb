@extends('layouts.app')
@section('title', 'Billing / Acknowledgement | XYZ Transport')
@section('page-nav-target', '#nav-sale')

@push('styles')
<style>
.app-main{padding:0!important}.billing-workspace{height:calc(100vh - 56px);display:flex;flex-direction:column;background:#fff}.bill-head{padding:10px 16px 8px;border-bottom:1px solid #cbd5e1;background:#f8fafc}.filter-btn{height:36px;min-width:260px;border:1px solid #94a3b8;background:#fff;padding:0 10px;text-align:left;font-weight:800;outline:none;white-space:nowrap;overflow:hidden;text-overflow:ellipsis}.filter-btn:focus{border-color:#047857;box-shadow:0 0 0 2px #d1fae5;background:#ecfdf5}.filter-btn.empty{color:#64748b;font-weight:600}.all-filter-btn{height:36px;border:1px solid #94a3b8;background:#fff;padding:0 16px;font-weight:900;color:#334155;outline:none}.all-filter-btn:hover,.all-filter-btn:focus{border-color:#047857;background:#ecfdf5;color:#065f46}.all-filter-btn.active{border-color:#047857;background:#08765b;color:#fff}.bill-body{flex:1;min-height:0;display:flex;flex-direction:column;overflow:hidden}.so-summary{display:grid;grid-template-columns:repeat(6,minmax(0,1fr));gap:8px;padding:9px 16px;border-bottom:1px solid #cbd5e1;background:#fff}.summary-box{border:1px solid #cbd5e1;background:#f8fafc;padding:7px 9px;min-width:0}.summary-box small{display:block;font-size:9px;font-weight:900;text-transform:uppercase;color:#64748b}.summary-box b{display:block;white-space:nowrap;overflow:hidden;text-overflow:ellipsis;font-size:12px}.billing-grid-wrap{flex:1;min-height:220px;overflow:auto;border-bottom:1px solid #cbd5e1}.billing-grid{border-collapse:collapse;min-width:1450px;width:100%;font-size:12px;table-layout:fixed}.billing-grid th{position:sticky;top:0;z-index:3;background:#dfe7f1;border-right:1px solid #aebccd;border-bottom:1px solid #94a3b8;height:33px;padding:4px 6px;text-align:center;font-size:10px;font-weight:900;text-transform:uppercase}.billing-grid td{height:34px;border-right:1px solid #cbd5e1;border-bottom:1px solid #cbd5e1;padding:5px 7px;background:#fff;font-weight:700}.billing-grid tr.pending td{background:#fffbea}.billing-grid tr.billed td{background:#ecfdf5;color:#475569}.billing-grid tr.editing-bill td{background:#e0f2fe;color:#0f172a}.billing-grid tr.billed td.status-cell{color:#047857}.trip-check{width:18px;height:18px;accent-color:#047857;outline:none}.trip-check:focus{box-shadow:0 0 0 3px #a7f3d0}.status-badge{font-size:10px;font-weight:900}.invoice-section{height:305px;overflow:auto;background:#f8fafc;border-top:1px solid #cbd5e1;scroll-margin-top:8px}.invoice-head{position:sticky;top:0;z-index:4;display:flex;align-items:center;padding:7px 16px;background:#eef2f7;border-bottom:1px solid #cbd5e1}.invoice-filter{position:sticky;top:35px;z-index:3;display:flex;flex-wrap:wrap;align-items:end;gap:8px;padding:7px 16px;background:#f8fafc;border-bottom:1px solid #cbd5e1}.invoice-filter label{display:block}.invoice-filter label span{display:block;margin-bottom:3px;font-size:9px;font-weight:900;text-transform:uppercase;color:#64748b}.invoice-date{height:32px;border:1px solid #94a3b8;background:#fff;padding:0 7px;font-size:11px;font-weight:800;outline:none}.invoice-date:focus{border-color:#047857;box-shadow:0 0 0 2px #d1fae5}.jump-btn{height:32px;border:1px solid #94a3b8;background:#fff;padding:0 10px;font-size:10px;font-weight:900;color:#334155}.jump-btn:hover,.jump-btn:focus{border-color:#047857;background:#ecfdf5;color:#065f46;outline:none}.jump-btn.primary{background:#08765b;color:#fff;border-color:#08765b}.invoice-table{width:100%;border-collapse:collapse;font-size:11px}.invoice-table th,.invoice-table td{border:1px solid #cbd5e1;padding:6px 7px;text-align:left}.invoice-table th{background:#dfe7f1;font-size:9px;text-transform:uppercase}.amount{text-align:right!important;white-space:nowrap}.action-link{border:0;background:transparent;color:#1d4ed8;text-decoration:underline;font-weight:900;cursor:pointer;padding:2px 4px}.action-link:focus{outline:2px solid #2563eb;outline-offset:1px}.action-link.danger{color:#b91c1c}.action-link.danger:focus{outline-color:#dc2626}.bill-foot{height:54px;display:flex;align-items:center;padding:7px 16px;background:#f8fafc;gap:10px}.bill-foot .status{font-size:11px;font-weight:900;color:#64748b}.bill-foot .status.ok{color:#047857}.bill-foot .status.error{color:#b91c1c}.foot-actions{margin-left:auto;display:flex;gap:8px}.vbtn{height:36px;border:1px solid #94a3b8;background:#fff;padding:0 14px;font-weight:900}.vbtn:focus{outline:2px solid #047857;outline-offset:1px}.vbtn:disabled{opacity:.45;cursor:not-allowed}.vbtn-primary{background:#08765b;color:#fff;border-color:#08765b}.modal-backdrop{position:fixed;inset:0;z-index:250;background:rgba(15,23,42,.58);display:flex;align-items:center;justify-content:center;padding:16px}.modal-backdrop.hidden{display:none!important}.modal-card{width:min(900px,97vw);max-height:94vh;overflow:auto;background:#fff;border:1px solid #64748b;box-shadow:0 24px 70px rgba(15,23,42,.35)}.modal-head{display:flex;align-items:center;justify-content:space-between;background:#055b46;color:#fff;padding:11px 16px}.modal-input{height:38px;border:1px solid #94a3b8;padding:0 8px;outline:none;width:100%;background:#fff}.modal-input:focus{border-color:#047857;box-shadow:0 0 0 2px #d1fae5}.modal-textarea{min-height:72px;padding:8px}.pay-summary{display:grid;grid-template-columns:repeat(3,1fr);gap:8px}.pay-summary>div{border:1px solid #cbd5e1;background:#f8fafc;padding:9px}.pay-summary small{display:block;font-size:9px;font-weight:900;color:#64748b;text-transform:uppercase}.pay-summary b{font-size:14px}.print-card{width:min(1120px,98vw);height:min(92vh,920px);display:flex;flex-direction:column;background:#fff;border:1px solid #64748b}.print-frame{flex:1;width:100%;border:0;background:#d1d5db}.attachment-list a{display:inline-block;margin:2px 4px 2px 0;color:#1d4ed8;text-decoration:underline;font-weight:800}.attachment-preview-grid{display:grid;grid-template-columns:repeat(auto-fill,minmax(145px,1fr));gap:8px;margin-top:8px}.attachment-preview-card{position:relative;min-height:84px;border:1px solid #cbd5e1;background:#f8fafc;padding:7px 28px 7px 7px;display:flex;gap:7px;align-items:center;overflow:hidden}.attachment-remove{position:absolute;right:4px;top:4px;width:22px;height:22px;border:1px solid #ef4444;background:#fff;color:#b91c1c;font-size:17px;font-weight:900;line-height:18px;cursor:pointer}.attachment-remove:focus{outline:2px solid #ef4444;outline-offset:1px}.attachment-preview-card img{width:54px;height:54px;object-fit:cover;border:1px solid #cbd5e1;background:#fff}.attachment-preview-icon{width:54px;height:54px;display:flex;align-items:center;justify-content:center;border:1px solid #cbd5e1;background:#fff;font-size:11px;font-weight:900;color:#b91c1c}.attachment-preview-name{font-size:10px;font-weight:800;overflow-wrap:anywhere;line-height:1.25}.empty-area{padding:28px;text-align:center;color:#64748b;font-weight:700}.kbd{border:1px solid #cbd5e1;background:#fff;padding:0 4px;font-size:9px;font-weight:900}
.lr-attachments{display:flex;min-width:250px;flex-wrap:wrap;align-items:center;gap:4px}.lr-attachment{display:inline-flex;max-width:180px;align-items:center;gap:4px;border:1px solid #cbd5e1;background:#f8fafc;padding:3px 5px;font-size:9px}.lr-attachment img{height:28px;width:36px;object-fit:cover}.lr-attachment-name{max-width:110px;overflow:hidden;text-overflow:ellipsis;white-space:nowrap}.lr-attachment-remove{border:0;background:transparent;color:#b91c1c;font-size:14px;font-weight:900}.lr-add{border:1px solid #047857;background:#ecfdf5;color:#065f46;padding:4px 7px;font-size:10px;font-weight:900}.missing-attachment td{box-shadow:inset 0 2px #dc2626,inset 0 -2px #dc2626}.pending-file{border-color:#f59e0b;background:#fffbeb}@media(max-width:1100px){.so-summary{grid-template-columns:repeat(3,minmax(0,1fr))}.filter-btn{min-width:210px}}
</style>
@endpush

@section('content')
@php
    $billFromDefault = request('bill_from', now()->startOfMonth()->toDateString());
    $billToDefault = request('bill_to', now()->endOfMonth()->toDateString());
@endphp
<div class="app-workspace billing-workspace" id="billingWorkspace">
    <div class="bill-head">
        <div class="flex flex-wrap items-end gap-3">
            <div class="mr-3"><h1 class="text-lg font-black">Billing / Acknowledgement</h1><p class="text-xs font-semibold text-slate-500">Select acknowledged trucks from one SO and generate one common customer bill.</p></div>
            <label><span class="mb-1 block text-[10px] font-black uppercase text-slate-500">Customer</span><button type="button" id="customerBtn" class="filter-btn {{ $selectedCustomer ? '' : 'empty' }}" data-customer-id="{{ $selectedCustomer?->id }}">{{ $selectedCustomer?->name ?: 'Select Customer' }}</button></label>
            <label><span class="mb-1 block text-[10px] font-black uppercase text-slate-500">Bills</span><button type="button" id="allBillsBtn" class="all-filter-btn {{ request()->boolean('all') && !$selectedCustomer && !$selectedOrder ? 'active' : '' }}">All</button></label>
            <label><span class="mb-1 block text-[10px] font-black uppercase text-slate-500">Pending SO</span><button type="button" id="soBtn" class="filter-btn {{ $selectedOrder ? '' : 'empty' }}" data-so-id="{{ $selectedOrder?->id }}" {{ $selectedCustomer ? '' : 'disabled' }}>{{ $selectedOrder?->so_number ?: 'Select SO' }}</button></label>
            <div class="ml-auto text-right">
                <div id="headerStatus" class="text-[11px] font-black text-emerald-700">Ready</div>
                <div class="mt-1 flex justify-end gap-1">
                    <button type="button" id="jumpBillListBtn" class="jump-btn" title="Go directly to Bill History filters">↓ Bill List</button>
                    <button type="button" id="closeBilling" class="h-8 w-8 border border-slate-300 bg-white font-black">×</button>
                </div>
            </div>
        </div>
        <div class="mt-2 flex flex-wrap gap-x-5 gap-y-1 text-[10px] font-bold text-slate-600">
            <span><b>Customer</b> Show only that customer's bills</span><span><b>All</b> Show bills for every customer</span><span><b>Enter Customer / SO</b> Open searchable selector</span><span><b>Enter on truck</b> Select + next truck</span><span><b>↑ ↓</b> Move truck rows</span><span><b>Alt+A</b> Check all pending</span><span><b>Ctrl+B</b> Create / Edit Bill</span><span><b>Esc</b> Close modal / focus Sale navbar</span>
        </div>
    </div>

    <div class="bill-body">
        <div class="so-summary hidden" id="soSummary">
            <div class="summary-box"><small>SO No.</small><b id="sumSo">-</b></div><div class="summary-box"><small>Route</small><b id="sumRoute">-</b></div><div class="summary-box"><small>Description / Service</small><b id="sumDescription">-</b></div><div class="summary-box"><small id="sumRateLabel">Per Trip Cost</small><b id="sumRate">₹0.00</b></div><div class="summary-box"><small id="sumQtyLabel">Trips</small><b id="sumTrips">0</b></div><div class="summary-box"><small>Pending Billing</small><b id="sumPending">0</b></div>
        </div>
        <div class="billing-grid-wrap" id="tripWrap">
            <table class="billing-grid">
                <colgroup><col style="width:55px"><col style="width:95px"><col style="width:85px"><col style="width:110px"><col style="width:110px"><col style="width:135px"><col style="width:150px"><col style="width:120px"><col style="width:160px"><col style="width:170px"><col style="width:290px"><col style="width:220px"></colgroup>
                <thead><tr><th>Select</th><th>Status</th><th>Sr No</th><th>LR No</th><th>LR Date</th><th>Lorry No</th><th>Vehicle Type</th><th>Ton (MT)</th><th>Company</th><th>Supplier</th><th>Bill No</th><th>Attachment</th><th>Description</th></tr></thead>
                <tbody id="tripBody"><tr><td colspan="13" class="empty-area">Select Customer and pending SO.</td></tr></tbody>
            </table>
        </div>

        <div class="invoice-section" id="invoiceSection">
            <div class="invoice-head">
                <div><b>Customer Bill History</b><span class="ml-2 text-[10px] font-semibold text-slate-500">View only. Payments are managed separately.</span></div>
                <div class="ml-auto text-[10px] font-bold text-slate-500">Edit loads that bill's trip entries in the table above</div>
            </div>
            <div class="invoice-filter" id="billHistoryFilter" tabindex="-1">
                <label>
                    <span>From Date</span>
                    <input id="billFromDate" type="date" class="invoice-date" value="{{ $billFromDefault }}">
                </label>
                <label>
                    <span>To Date</span>
                    <input id="billToDate" type="date" class="invoice-date" value="{{ $billToDefault }}">
                </label>
                <button type="button" id="applyBillDateFilter" class="jump-btn primary">Apply</button>
                <button type="button" id="resetBillDateFilter" class="jump-btn">This Month</button>
                <button type="button" id="jumpPageTopBtn" class="jump-btn">↑ Top</button>
                <div id="billDateRangeText" class="ml-auto pb-2 text-[10px] font-bold text-slate-500"></div>
            </div>
            <table class="invoice-table"><thead><tr><th>Bill No</th><th>Date</th><th>Customer</th><th>SO No</th><th>LR No</th><th>Trips</th><th class="amount">Total</th><th class="amount">Paid</th><th class="amount">Outstanding</th><th>Attachments</th><th>Edit</th><th>Print</th><th>Delete</th></tr></thead><tbody id="invoiceBody"><tr><td colspan="13" class="empty-area">Select a Customer or click All to see bills.</td></tr></tbody></table>
        </div>
    </div>

    <div class="bill-foot">
        <button type="button" id="checkAllBtn" class="vbtn">Check All <span class="kbd">Alt+A</span></button>
        <div id="footerStatus" class="status">No trucks selected</div>
        <div class="foot-actions"><button type="button" id="cancelEditBtn" class="vbtn hidden">Cancel Edit</button><button type="button" id="createBillBtn" class="vbtn vbtn-primary">Create Bill <span class="kbd">Ctrl+B</span></button></div>
    </div>
</div>

<div class="modal-backdrop hidden" id="billModal" role="dialog" aria-modal="true">
    <div class="modal-card">
        <div class="modal-head"><h2 id="billModalTitle" class="font-black">Create Invoice from Acknowledged Trucks</h2><button type="button" id="billClose" class="text-2xl">×</button></div>
        <form id="billForm" class="p-4" enctype="multipart/form-data">
            <div class="pay-summary"><div><small id="draftCountLabel">Selected Trucks</small><b id="draftTrips">0</b></div><div id="draftTonWrap" class="hidden"><small>Total Ton (MT)</small><b id="draftTon">0</b></div><div><small>Company</small><b id="draftCompany">-</b></div><div><small>Next Bill No.</small><b id="draftBillNo">Auto</b></div><div><small>Tax Mode</small><b id="draftTaxMode">RCM</b></div><div><small>Customer Freight</small><b id="draftFreight">₹0.00</b></div><div><small>GST</small><b id="draftGst">₹0.00</b></div><div><small>Other Charges</small><b id="draftOther">₹0.00</b></div><div><small>Total Invoice Amount</small><b id="draftTotal">₹0.00</b></div></div>
            <div id="draftRcmNote" class="mt-2 hidden border border-amber-300 bg-amber-50 p-2 text-xs font-black text-amber-900">RCM @5%: <span id="draftRcm">₹0.00</span> · GST @5% WILL BE PAID BY SERVICE USER UNDER RCM (If Applicable)</div>
            <div class="mt-4 grid grid-cols-1 gap-3 md:grid-cols-2">
                <label><span class="mb-1 block text-[10px] font-black uppercase text-slate-500">Acknowledgement / Invoice Date</span><input id="invoiceDate" name="invoice_date" type="date" class="modal-input"></label>
                <label><span class="mb-1 block text-[10px] font-black uppercase text-slate-500">Customer Freight <span class="text-red-700">*</span></span><input id="billTotalAmount" name="customer_freight" type="number" step="0.01" min="0.01" class="modal-input" autocomplete="off"></label>
                <label class="md:col-span-2"><span class="mb-1 block text-[10px] font-black uppercase text-slate-500">Remarks</span><textarea id="billRemarks" name="remarks" class="modal-input modal-textarea"></textarea></label>
            </div>
            <div class="mt-4 flex justify-end gap-2"><button type="button" id="billCancel" class="vbtn">Cancel</button><button type="submit" id="billSubmit" class="vbtn vbtn-primary">Create Bill & Print <span class="kbd">Ctrl+S</span></button></div>
            <div class="mt-2 text-right text-[10px] font-semibold text-slate-500">Enter: Date → Customer Freight → Remarks → Save · Esc Close</div>
        </form>
    </div>
</div>

<input id="lrAttachmentPicker" type="file" accept=".pdf,.jpg,.jpeg,.png,.webp" multiple class="hidden">

<div class="modal-backdrop hidden" id="printModal" role="dialog" aria-modal="true">
    <div class="print-card">
        <div class="modal-head"><h2 class="font-black">Tax Invoice Preview</h2><div class="flex gap-2"><button type="button" id="printNow" class="border border-white/40 px-3 py-1 font-black">Print</button><button type="button" id="printClose" class="text-2xl">×</button></div></div>
        <iframe id="printFrame" class="print-frame" title="Tax Invoice"></iframe>
        <div class="px-4 py-2 text-right text-[10px] font-semibold text-slate-500">Esc closes preview and returns to Billing page.</div>
    </div>
</div>
@endsection

@push('scripts')
<script>
document.addEventListener('DOMContentLoaded',()=>{
    const csrf=document.querySelector('meta[name="csrf-token"]').content;
    const routes={data:@json(route('sale.billing.data')),numberPreview:@json(route('sale.billing.number-preview')),soOptions:@json(route('sale.billing.so-options')),store:@json(route('sale.billing.store')),base:@json(url('/sale/bills'))};
    const customerBtn=document.getElementById('customerBtn'),allBillsBtn=document.getElementById('allBillsBtn'),soBtn=document.getElementById('soBtn'),tripBody=document.getElementById('tripBody'),invoiceBody=document.getElementById('invoiceBody'),tripWrap=document.getElementById('tripWrap');
    const footerStatus=document.getElementById('footerStatus'),headerStatus=document.getElementById('headerStatus'),checkAllBtn=document.getElementById('checkAllBtn'),createBillBtn=document.getElementById('createBillBtn'),cancelEditBtn=document.getElementById('cancelEditBtn'),attachmentPicker=document.getElementById('lrAttachmentPicker');
    const invoiceSection=document.getElementById('invoiceSection'),billHistoryFilter=document.getElementById('billHistoryFilter'),billFromDate=document.getElementById('billFromDate'),billToDate=document.getElementById('billToDate'),applyBillDateFilter=document.getElementById('applyBillDateFilter'),resetBillDateFilter=document.getElementById('resetBillDateFilter'),jumpBillListBtn=document.getElementById('jumpBillListBtn'),jumpPageTopBtn=document.getElementById('jumpPageTopBtn'),billDateRangeText=document.getElementById('billDateRangeText');
    const initialParams=new URL(window.location.href).searchParams;
    const initialEditId=Number(initialParams.get('edit_invoice_id'))||null;
    let initialVoucherId=Number(initialParams.get('voucher_id'))||null;
    let shortcutSelectionApplied=false;
    let state={customerId:Number(customerBtn.dataset.customerId)||null,customerName:customerBtn.textContent.trim(),soId:Number(soBtn.dataset.soId)||null,allBills:initialParams.get('all')==='1'&&!Number(customerBtn.dataset.customerId)&&!Number(soBtn.dataset.soId)&&!initialEditId,billFrom:billFromDate.value,billTo:billToDate.value,order:null,trips:[],invoices:[],selected:new Set(),tripOpener:null,editOpener:null,editReturn:null,printOpener:null,editingInvoiceId:initialEditId,editingInvoice:null,pendingFiles:new Map(),removedAttachmentIds:new Set(),attachmentVoucherId:null};
    const money=n=>'₹'+Number(n||0).toLocaleString('en-IN',{minimumFractionDigits:2,maximumFractionDigits:2});
    const esc=s=>String(s??'').replace(/[&<>'"]/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;',"'":'&#39;','"':'&quot;'}[c]));
    const today=()=>{const d=new Date(),o=d.getTimezoneOffset();return new Date(d.getTime()-o*60000).toISOString().slice(0,10)};
    async function responseData(response,fallback){const type=response.headers.get('content-type')||'';if(!type.includes('application/json'))throw new Error(fallback);return response.json();}
    const setStatus=(msg,type='')=>{footerStatus.textContent=msg;footerStatus.className='status '+type;headerStatus.textContent=msg;headerStatus.className='text-[11px] font-black '+(type==='error'?'text-red-700':'text-emerald-700')};
    function syncAllButton(){allBillsBtn.classList.toggle('active',!!state.allBills);allBillsBtn.setAttribute('aria-pressed',state.allBills?'true':'false');}
    function syncButtons(){const edit=!!state.editingInvoiceId;checkAllBtn.disabled=edit||state.allBills||!state.order;cancelEditBtn.classList.toggle('hidden',!edit);createBillBtn.disabled=!edit&&(state.allBills||!state.order);createBillBtn.innerHTML=edit?'Edit Bill <span class="kbd">Ctrl+B</span>':'Create Bill <span class="kbd">Ctrl+B</span>';syncAllButton();}
    const updateUrl=()=>{const u=new URL(window.location.href);state.customerId?u.searchParams.set('customer_id',state.customerId):u.searchParams.delete('customer_id');state.soId?u.searchParams.set('sales_order_id',state.soId):u.searchParams.delete('sales_order_id');state.editingInvoiceId?u.searchParams.set('edit_invoice_id',state.editingInvoiceId):u.searchParams.delete('edit_invoice_id');state.allBills&&!state.customerId&&!state.editingInvoiceId?u.searchParams.set('all','1'):u.searchParams.delete('all');state.billFrom?u.searchParams.set('bill_from',state.billFrom):u.searchParams.delete('bill_from');state.billTo?u.searchParams.set('bill_to',state.billTo):u.searchParams.delete('bill_to');history.replaceState({},'',u.pathname+u.search)};
    function clearAttachmentDraft(){state.pendingFiles.forEach(files=>files.forEach(item=>URL.revokeObjectURL(item.url)));state.pendingFiles=new Map();state.removedAttachmentIds=new Set();state.attachmentVoucherId=null;attachmentPicker.value='';}
    function clearEdit(){state.editingInvoiceId=null;state.editingInvoice=null;state.editOpener=null;state.editReturn=null;clearAttachmentDraft();syncButtons();}

    const currentMonthRange=()=>{
        const d=new Date(),year=d.getFullYear(),month=d.getMonth();
        const localDate=x=>{const off=x.getTimezoneOffset();return new Date(x.getTime()-off*60000).toISOString().slice(0,10);};
        return {from:localDate(new Date(year,month,1)),to:localDate(new Date(year,month+1,0))};
    };
    const humanDate=value=>{if(!value)return '-';const [y,m,d]=value.split('-');return `${d}-${m}-${y}`;};
    const syncBillDateText=()=>{billDateRangeText.textContent=`Showing ${humanDate(state.billFrom)} to ${humanDate(state.billTo)}`;};
    async function applyBillHistoryDates(){
        const from=billFromDate.value,to=billToDate.value;
        if(!from||!to){window.AppToast?.('Please select both From Date and To Date.','error');(!from?billFromDate:billToDate).focus();return;}
        if(from>to){window.AppToast?.('From Date cannot be after To Date.','error');billFromDate.focus();return;}
        state.billFrom=from;state.billTo=to;syncBillDateText();updateUrl();await loadData(false);invoiceSection.scrollTop=0;setTimeout(()=>billFromDate.focus(),20);
    }
    applyBillDateFilter.addEventListener('click',applyBillHistoryDates);
    resetBillDateFilter.addEventListener('click',async()=>{const range=currentMonthRange();billFromDate.value=range.from;billToDate.value=range.to;state.billFrom=range.from;state.billTo=range.to;syncBillDateText();updateUrl();await loadData(false);invoiceSection.scrollTop=0;setTimeout(()=>billFromDate.focus(),20);});
    [billFromDate,billToDate].forEach((input,index)=>{
        input.addEventListener('keydown',e=>{
            if(e.key==='Backspace'){e.preventDefault();input.value='';return;}
            if(e.key==='Enter'){e.preventDefault();if(index===0)billToDate.focus();else applyBillDateFilter.focus();}
        });
    });
    jumpBillListBtn.addEventListener('click',()=>{invoiceSection.scrollIntoView({behavior:'smooth',block:'start'});invoiceSection.scrollTop=0;setTimeout(()=>billFromDate.focus(),250);});
    jumpPageTopBtn.addEventListener('click',()=>{document.getElementById('billingWorkspace').scrollIntoView({behavior:'smooth',block:'start'});setTimeout(()=>customerBtn.focus(),250);});

    function openCustomer(search=''){
        window.MasterSelector.open({type:'customers',title:'Select Customer',search,opener:customerBtn,onSelect:item=>{clearEdit();state.allBills=false;state.customerId=Number(item.id);state.customerName=item.name;state.soId=null;state.order=null;state.selected.clear();customerBtn.dataset.customerId=item.id;customerBtn.textContent=item.name;customerBtn.classList.remove('empty');soBtn.dataset.soId='';soBtn.textContent='Select SO';soBtn.classList.add('empty');soBtn.disabled=false;syncButtons();updateUrl();loadData(false).then(()=>setTimeout(()=>soBtn.focus(),20));}});
    }
    function openSO(search=''){
        if(!state.customerId){setStatus('Select Customer first.','error');window.AppToast?.('Select Customer first.','error');customerBtn.focus();return;}
        const url=routes.soOptions+'?customer_id='+encodeURIComponent(state.customerId);
        window.MasterSelector.open({url,title:'Select Pending SO',search,opener:soBtn,onSelect:item=>{clearEdit();state.soId=Number(item.id);state.selected.clear();soBtn.dataset.soId=item.id;soBtn.textContent=item.so_number||item.name;soBtn.classList.remove('empty');updateUrl();loadData(true);}});
    }
    function showAllBills(){clearEdit();state.allBills=true;state.customerId=null;state.customerName='';state.soId=null;state.order=null;state.selected.clear();customerBtn.dataset.customerId='';customerBtn.textContent='Select Customer';customerBtn.classList.add('empty');soBtn.dataset.soId='';soBtn.textContent='Select SO';soBtn.classList.add('empty');soBtn.disabled=true;syncButtons();updateUrl();loadData(false).then(()=>setTimeout(()=>allBillsBtn.focus(),20));}
    customerBtn.addEventListener('click',()=>openCustomer());allBillsBtn.addEventListener('click',showAllBills);soBtn.addEventListener('click',()=>openSO());
    [customerBtn,soBtn].forEach(btn=>btn.addEventListener('keydown',e=>{if(e.key==='Enter'){e.preventDefault();btn===customerBtn?openCustomer():openSO();}else if(e.key==='Backspace'){e.preventDefault();clearEdit();state.allBills=false;if(btn===customerBtn){state.customerId=null;state.customerName='';state.soId=null;customerBtn.dataset.customerId='';customerBtn.textContent='Select Customer';customerBtn.classList.add('empty');soBtn.dataset.soId='';soBtn.textContent='Select SO';soBtn.classList.add('empty');soBtn.disabled=true;}else{state.soId=null;soBtn.dataset.soId='';soBtn.textContent='Select SO';soBtn.classList.add('empty');}state.selected.clear();syncButtons();updateUrl();loadData(false);}}));

    async function loadData(focusTrips=false){
        const u=new URL(routes.data,window.location.origin);if(state.customerId)u.searchParams.set('customer_id',state.customerId);if(state.soId)u.searchParams.set('sales_order_id',state.soId);if(state.editingInvoiceId)u.searchParams.set('edit_invoice_id',state.editingInvoiceId);if(state.allBills&&!state.customerId&&!state.editingInvoiceId)u.searchParams.set('all','1');if(state.billFrom)u.searchParams.set('bill_from',state.billFrom);if(state.billTo)u.searchParams.set('bill_to',state.billTo);
        try{setStatus('Loading...');const r=await fetch(u,{headers:{Accept:'application/json'}}),d=await responseData(r,'Unable to load billing data.');if(!r.ok)throw new Error(d.message||'Unable to load billing data');
            state.allBills=!!d.all_bills;
            state.billFrom=d.bill_from||state.billFrom;state.billTo=d.bill_to||state.billTo;billFromDate.value=state.billFrom;billToDate.value=state.billTo;syncBillDateText();
            if(d.customer){state.allBills=false;state.customerId=Number(d.customer.id);state.customerName=d.customer.name;customerBtn.dataset.customerId=d.customer.id;customerBtn.textContent=d.customer.name;customerBtn.classList.remove('empty');soBtn.disabled=false;}
            state.order=d.order;state.trips=d.trips||[];state.invoices=d.invoices||[];state.editingInvoice=d.editing_invoice||null;if(state.order){state.allBills=false;state.soId=Number(state.order.id);soBtn.dataset.soId=state.order.id;soBtn.textContent=state.order.so_number;soBtn.classList.remove('empty');}
            state.selected=new Set([...state.selected].filter(id=>state.trips.some(t=>t.id===id&&!t.billed)));
            let shortcutVoucher=null;
            if(!state.editingInvoiceId&&initialVoucherId){
                shortcutVoucher=state.trips.find(t=>Number(t.id)===Number(initialVoucherId))||null;
                if(shortcutVoucher&&!shortcutVoucher.billed){
                    state.selected.add(Number(shortcutVoucher.id));
                    shortcutSelectionApplied=true;
                }else if(shortcutVoucher?.billed){
                    window.AppToast?.(`LR ${shortcutVoucher.lr_no||shortcutVoucher.sr_no} is already billed.`,'warning',4500);
                }
                initialVoucherId=null;
                const cleanUrl=new URL(window.location.href);
                cleanUrl.searchParams.delete('voucher_id');
                history.replaceState({},'',cleanUrl.pathname+cleanUrl.search);
            }
            renderAll();syncButtons();updateUrl();setStatus(state.editingInvoice?`Editing ${state.editingInvoice.bill_no} · ${state.order?.billing_type==='ton'?Number(state.editingInvoice.total_ton||0).toFixed(3)+' MT':state.trips.length+' trip(s)'} loaded`:state.order?`${state.order.pending_count} LR(s) pending billing`:state.allBills?`${state.invoices.length} bill(s) loaded`:'Ready','ok');
            if(shortcutSelectionApplied&&shortcutVoucher){
                setTimeout(()=>{const c=tripBody.querySelector(`[data-trip-check="${shortcutVoucher.id}"]`);const row=tripBody.querySelector(`[data-voucher-row="${shortcutVoucher.id}"]`);row?.scrollIntoView({block:'center',inline:'nearest'});c?.focus();},30);
            }else if(focusTrips)setTimeout(()=>focusFirstPending(),20);
            return true;
        }catch(err){setStatus(err.message||'Unable to load','error');window.AppToast?.(err.message||'Unable to load billing data.','error');return false;}
    }
    function renderAll(){renderSummary();renderTrips();renderInvoices();updateSelectionStatus();}
    function renderSummary(){const box=document.getElementById('soSummary');if(!state.order){box.classList.add('hidden');return;}box.classList.remove('hidden');document.getElementById('sumSo').textContent=state.order.so_number;document.getElementById('sumRoute').textContent=`${state.order.from_location} → ${state.order.to_location}`;document.getElementById('sumDescription').textContent=state.order.description||'-';document.getElementById('sumRateLabel').textContent=state.order.billing_type==='ton'?'Rate per Ton':'Per Trip Cost';document.getElementById('sumRate').textContent=money(state.order.billing_type==='ton'?state.order.rate_per_ton:state.order.per_trip_cost);const isTon=state.order.billing_type==='ton';document.getElementById('sumQtyLabel').textContent=isTon?'MT Dispatched / Ordered':'Trips';document.getElementById('sumTrips').textContent=isTon?`${Number(state.order.dispatched_ton||0).toFixed(3)} / ${Number(state.order.total_ton||0).toFixed(3)} MT`:`${state.order.billed_count} billed / ${state.order.voucher_count} sent / ${state.order.trips_quantity} ordered`;document.getElementById('sumPending').textContent=state.order.pending_count;}
    function savedAttachments(trip){return (trip.attachments||[]).filter(item=>!state.removedAttachmentIds.has(Number(item.id)));}
    function pendingAttachments(voucherId){return state.pendingFiles.get(Number(voucherId))||[];}
    function attachmentMarkup(trip,editing){const saved=savedAttachments(trip).map(item=>{const image=(item.mime_type||'').startsWith('image/');return `<span class="lr-attachment">${image?`<img src="${item.url}" alt="">`:'<b>PDF</b>'}<a class="lr-attachment-name text-blue-700 underline" href="${item.url}" target="_blank" rel="noopener" title="${esc(item.name)}">${esc(item.name)}</a>${editing?`<button type="button" class="lr-attachment-remove" data-remove-saved="${item.id}" data-voucher-id="${trip.id}" aria-label="Remove ${esc(item.name)}">×</button>`:''}</span>`;}).join('');const pending=pendingAttachments(trip.id).map((item,index)=>`<span class="lr-attachment pending-file">${item.file.type.startsWith('image/')?`<img src="${item.url}" alt="">`:'<b>PDF</b>'}<span class="lr-attachment-name" title="${esc(item.file.name)}">${esc(item.file.name)}</span><button type="button" class="lr-attachment-remove" data-remove-pending="${index}" data-voucher-id="${trip.id}" aria-label="Remove ${esc(item.file.name)}">×</button></span>`).join('');const canAdd=editing||!trip.billed;return `<div class="lr-attachments">${saved}${pending}${canAdd?`<button type="button" class="lr-add" data-add-attachment="${trip.id}">+ Add Attachment</button>`:''}</div>`;}
    function renderTrips(){if(!state.order){tripBody.innerHTML=`<tr><td colspan="13" class="empty-area">${state.allBills?'All mode shows bill history only. Select a Customer and Pending SO to create / acknowledge a bill.':'Select Customer and pending SO.'}</td></tr>`;return;}if(!state.trips.length){tripBody.innerHTML='<tr><td colspan="13" class="empty-area">No voucher/truck entries found.</td></tr>';return;}const editing=!!state.editingInvoiceId;tripBody.innerHTML=state.trips.map((t,i)=>`<tr class="${editing?'editing-bill':(t.billed?'billed':'pending')}" data-trip-row="${i}" data-voucher-row="${t.id}"><td class="text-center">${editing||t.billed?'<span class="status-badge">✓</span>':`<input type="checkbox" class="trip-check" data-trip-check="${t.id}" data-trip-index="${i}" ${state.selected.has(t.id)?'checked':''}>`}</td><td class="status-cell"><span class="status-badge">${editing?'IN BILL':(t.billed?'BILLED':'PENDING')}</span></td><td>${esc(t.sr_no)}</td><td>${esc(t.lr_no||'-')}</td><td>${esc(t.lr_date||'-')}</td><td>${esc(t.lorry_number||'-')}</td><td>${esc(t.vehicle_type||'-')}</td><td>${state.order.billing_type==='ton'?Number(t.actual_ton||0).toFixed(3):'-'}</td><td>${esc(t.company_name||'-')}</td><td>${esc(t.supplier||'-')}</td><td>${t.billed?`<button type="button" class="action-link" data-print-invoice="${t.invoice_id}">${esc(t.bill_no)}</button>`:'-'}</td><td>${attachmentMarkup(t,editing)}</td><td>${esc(t.description||'-')}</td></tr>`).join('');}
    function invoiceLrMarkup(invoice){
        const lrNumbers=String(invoice.lr_numbers_text||'').split(',').map(v=>v.trim()).filter(Boolean);
        if(!lrNumbers.length)return '-';
        const attachments=invoice.attachments||[];
        return lrNumbers.map(lr=>{
            const needle=lr.toLowerCase();
            const attachment=attachments.find(a=>{
                const attachmentLr=String(a.lr_no||a.voucher_lr_no||a.lr_number||'').trim().toLowerCase();
                if(attachmentLr&&attachmentLr===needle)return true;
                const name=String(a.name||a.original_name||'').trim().toLowerCase();
                return name===needle||name.startsWith(needle+' -')||name.startsWith(needle+'_')||name.startsWith(needle+' ');
            });
            return attachment?.url
                ? `<a href="${esc(attachment.url)}" target="_blank" rel="noopener" class="action-link" title="Open attachment for LR ${esc(lr)}">${esc(lr)}</a>`
                : esc(lr);
        }).join(', ');
    }
    function renderInvoices(){if(!state.customerId&&!state.allBills){invoiceBody.innerHTML='<tr><td colspan="13" class="empty-area">Select a Customer or click All to see bills.</td></tr>';return;}if(!state.invoices.length){invoiceBody.innerHTML=`<tr><td colspan="13" class="empty-area">No bills found from ${esc(humanDate(state.billFrom))} to ${esc(humanDate(state.billTo))} for this selection.</td></tr>`;return;}invoiceBody.innerHTML=state.invoices.map(i=>`<tr><td><b>${esc(i.bill_no)}</b></td><td>${esc(i.invoice_date)}</td><td><b>${esc(i.customer_name||'-')}</b></td><td>${esc(i.so_number||'-')}</td><td>${invoiceLrMarkup(i)}</td><td>${i.trip_count}</td><td class="amount"><b>${money(i.total_amount)}</b></td><td class="amount">${money(i.paid_amount)}</td><td class="amount" style="color:${i.outstanding>0?'#b91c1c':'#047857'}"><b>${money(i.outstanding)}</b></td><td class="attachment-list">${i.attachments?.length?i.attachments.map(a=>`<a href="${a.url}" target="_blank" rel="noopener">${esc(a.name)}</a>`).join(''):'-'}</td><td><button type="button" class="action-link" data-edit-invoice="${i.id}">Edit</button></td><td><button type="button" class="action-link" data-print-invoice="${i.id}">Print</button></td><td><button type="button" class="action-link danger" data-delete-invoice="${i.id}" data-bill-no="${esc(i.bill_no)}">Delete</button></td></tr>`).join('');}
    function pendingChecks(){return Array.from(document.querySelectorAll('[data-trip-check]'));}
    function focusFirstPending(){pendingChecks()[0]?.focus();}
    function focusCheckByPosition(current,delta){const arr=pendingChecks();const i=arr.indexOf(current);arr[Math.max(0,Math.min(arr.length-1,i+delta))]?.focus();}
    tripBody.addEventListener('change',e=>{const c=e.target.closest('[data-trip-check]');if(!c)return;const id=Number(c.dataset.tripCheck);c.checked?state.selected.add(id):state.selected.delete(id);updateSelectionStatus();});
    tripBody.addEventListener('keydown',e=>{const c=e.target.closest('[data-trip-check]');if(!c)return;if(e.key==='Enter'){e.preventDefault();c.checked=!c.checked;c.dispatchEvent(new Event('change',{bubbles:true}));focusCheckByPosition(c,1);}else if(e.key==='ArrowDown'){e.preventDefault();focusCheckByPosition(c,1);}else if(e.key==='ArrowUp'){e.preventDefault();focusCheckByPosition(c,-1);}});
    tripBody.addEventListener('click',e=>{const add=e.target.closest('[data-add-attachment]');if(add){state.attachmentVoucherId=Number(add.dataset.addAttachment);attachmentPicker.value='';attachmentPicker.click();return;}const removePending=e.target.closest('[data-remove-pending]');if(removePending){const voucherId=Number(removePending.dataset.voucherId),files=pendingAttachments(voucherId),index=Number(removePending.dataset.removePending);if(files[index])URL.revokeObjectURL(files[index].url);files.splice(index,1);state.pendingFiles.set(voucherId,files);renderTrips();setTimeout(()=>tripBody.querySelector(`[data-add-attachment="${voucherId}"]`)?.focus(),0);return;}const removeSaved=e.target.closest('[data-remove-saved]');if(removeSaved&&state.editingInvoiceId){state.removedAttachmentIds.add(Number(removeSaved.dataset.removeSaved));const voucherId=Number(removeSaved.dataset.voucherId);renderTrips();setTimeout(()=>tripBody.querySelector(`[data-add-attachment="${voucherId}"]`)?.focus(),0);return;}const p=e.target.closest('[data-print-invoice]');if(p)openPrint(Number(p.dataset.printInvoice),p,true);});
    attachmentPicker.addEventListener('change',()=>{const selected=Array.from(attachmentPicker.files||[]),voucherId=state.attachmentVoucherId;if(!selected.length||!voucherId)return;const allowed=['application/pdf','image/jpeg','image/png','image/webp'],files=pendingAttachments(voucherId),savedCount=savedAttachments(state.trips.find(t=>Number(t.id)===voucherId)||{}).length;let rejected=false;for(const file of selected){if(!allowed.includes(file.type)){window.AppToast?.(`${file.name}: only PDF, JPG, PNG or WEBP files are allowed.`,'error');rejected=true;continue;}if(file.size>10*1024*1024){window.AppToast?.(`${file.name}: attachment must not exceed 10 MB.`,'error');rejected=true;continue;}if(savedCount+files.length>=20){window.AppToast?.('A maximum of 20 attachments is allowed per LR.','warning');rejected=true;break;}files.push({file,url:URL.createObjectURL(file)});}state.pendingFiles.set(voucherId,files);renderTrips();if(!rejected||files.length)setTimeout(()=>tripBody.querySelector(`[data-add-attachment="${voucherId}"]`)?.focus(),0);});
    function selectedTrips(){return state.trips.filter(t=>state.selected.has(Number(t.id)));}
    function isTonBilling(){return (state.editingInvoice?.billing_type || state.order?.billing_type || 'trip')==='ton';}
    function billTonnage(){return (state.editingInvoice ? state.trips : selectedTrips()).reduce((sum,t)=>sum+Number(t.actual_ton||0),0);}
    function selectedDefaultFreight(){if(isTonBilling()){return Number(selectedTrips().reduce((sum,t)=>sum+Math.round(Number(t.actual_ton||0)*Number(state.order?.rate_per_ton||0)*100)/100,0).toFixed(2));}return selectedTrips().length*Number(state.order?.per_trip_cost||0);}
    function selectedOtherCharges(){return selectedTrips().reduce((sum,t)=>sum+Number(t.other_charges||0),0);}
    function taxMode(){const mode=state.editingInvoice?.tax_mode||state.order?.tax_mode;return ['rcm','hiring','gst','na'].includes(mode)?mode:'rcm';}
    function invoiceMath(freight,other){const mode=taxMode(),rate=mode==='hiring'?18:(mode==='gst'?Number(state.editingInvoice?.gst_rate??state.order?.gst_rate??0):0),gst=freight*rate/100,rcm=mode==='rcm'?freight*.05:0;return{mode,rate,gst,rcm,total:freight+gst+other};}
    function updateSelectionStatus(){const ton=isTonBilling();if(state.editingInvoice){footerStatus.textContent=ton?`Editing ${state.editingInvoice.bill_no} · ${Number(state.editingInvoice.total_ton||0).toFixed(3)} MT`:`Editing ${state.editingInvoice.bill_no} · ${state.trips.length} trip(s)`;return;}const c=state.selected.size,freight=selectedDefaultFreight(),other=selectedOtherCharges(),math=invoiceMath(freight,other);footerStatus.textContent=c?(ton?`${billTonnage().toFixed(3)} MT selected · Freight ${money(freight)} · Total ${money(math.total)}`:`${c} truck(s) selected · Freight ${money(freight)} · Total ${money(math.total)}`):'No trucks selected';}
    function toggleAll(){if(!state.order||state.editingInvoiceId)return;const pending=state.trips.filter(t=>!t.billed).map(t=>t.id);const all=pending.length&&pending.every(id=>state.selected.has(id));state.selected=new Set(all?[]:pending);renderTrips();updateSelectionStatus();if(!all)focusFirstPending();}
    checkAllBtn.addEventListener('click',toggleAll);

    const billModal=document.getElementById('billModal'),billForm=document.getElementById('billForm'),invoiceDate=document.getElementById('invoiceDate'),totalInput=document.getElementById('billTotalAmount'),remarksInput=document.getElementById('billRemarks'),billSubmit=document.getElementById('billSubmit');
    function updateDraft(){const editing=!!state.editingInvoiceId,freight=Number(totalInput.value||0),other=editing?Number(state.editingInvoice?.other_charges||0):selectedOtherCharges(),math=invoiceMath(freight,other),count=state.editingInvoice?Number(state.editingInvoice.trip_count||state.trips.length):state.selected.size;document.getElementById('draftTrips').textContent=count;document.getElementById('draftCountLabel').textContent=isTonBilling()?'Selected LRs':'Selected Trucks';document.getElementById('draftTonWrap').classList.toggle('hidden',!isTonBilling());document.getElementById('draftTon').textContent=(editing?Number(state.editingInvoice?.total_ton||0):billTonnage()).toFixed(3)+' MT';document.getElementById('draftTaxMode').textContent=math.mode.toUpperCase();document.getElementById('draftFreight').textContent=money(freight);document.getElementById('draftGst').textContent=money(math.gst);document.getElementById('draftOther').textContent=money(other);document.getElementById('draftTotal').textContent=money(math.total);document.getElementById('draftRcm').textContent=money(math.rcm);document.getElementById('draftRcmNote').classList.toggle('hidden',math.mode!=='rcm');}
    function selectedBillCompany(){
        const ids=requiredVoucherIds();
        const selectedTrips=state.trips.filter(trip=>ids.includes(Number(trip.id)));
        const companyIds=[...new Set(selectedTrips.map(trip=>Number(trip.company_id)||0).filter(Boolean))];
        if(companyIds.length!==1)return null;
        const trip=selectedTrips.find(item=>Number(item.company_id)===companyIds[0]);
        return {id:companyIds[0],name:trip?.company_name||'-'};
    }
    async function refreshBillNumberPreview(){
        const editing=!!state.editingInvoiceId;
        const company=editing?{id:Number(state.editingInvoice?.company_id)||0,name:state.editingInvoice?.company_name||'-'}:selectedBillCompany();
        document.getElementById('draftCompany').textContent=company?.name||'-';
        const numberEl=document.getElementById('draftBillNo');
        if(editing){numberEl.textContent=state.editingInvoice?.bill_no||'-';return;}
        if(!company){numberEl.textContent='Select one Company';return;}
        numberEl.textContent='Checking...';
        try{const u=new URL(routes.numberPreview,window.location.origin);u.searchParams.set('company_id',company.id);const r=await fetch(u,{headers:{Accept:'application/json'}}),d=await responseData(r,'Unable to preview Bill Number.');numberEl.textContent=r.ok&&d.number?d.number:(d.message||'Series unavailable');}
        catch(e){numberEl.textContent='Series unavailable';}
    }

    function openBill(){const editing=!!state.editingInvoiceId;if(!state.customerId||!state.soId){window.AppToast?.('Select Customer and SO first.','error');return;}if(!editing&&!state.selected.size){window.AppToast?.('Select at least one acknowledged truck.','error');focusFirstPending();return;}if(editing&&!state.editingInvoice){window.AppToast?.('Bill details are still loading.','warning');return;}if(!editing&&!selectedBillCompany()){window.AppToast?.('Select trucks from only one Company for one bill.','error',5500);return;}state.tripOpener=document.activeElement;invoiceDate.value=editing?(state.editingInvoice.invoice_date_raw||today()):today();totalInput.value=editing?Number(state.editingInvoice.customer_freight||0).toFixed(2):selectedDefaultFreight().toFixed(2);totalInput.readOnly=isTonBilling();totalInput.style.background=isTonBilling()?'#e2e8f0':'';totalInput.title=isTonBilling()?'Calculated automatically from selected voucher MT × Rate/Ton':'';remarksInput.value=editing?(state.editingInvoice.remarks||''):'';document.getElementById('billModalTitle').textContent=editing?`Edit ${state.editingInvoice.bill_no}`:'Create Invoice from Acknowledged Trucks';billSubmit.innerHTML=editing?'Save Changes & Print <span class="kbd">Ctrl+S</span>':'Create Bill & Print <span class="kbd">Ctrl+S</span>';updateDraft();refreshBillNumberPreview();billModal.classList.remove('hidden');setTimeout(()=>invoiceDate.focus(),20);}
    function closeBill(){billModal.classList.add('hidden');const target=state.tripOpener?.isConnected?state.tripOpener:createBillBtn;setTimeout(()=>target.focus(),0);}
    function requiredVoucherIds(){return state.editingInvoiceId?state.trips.map(trip=>Number(trip.id)):[...state.selected].map(Number);}
    function missingAttachmentTrip(){if(state.editingInvoiceId&&(state.editingInvoice?.legacy_attachments||[]).length)return null;return state.trips.find(trip=>requiredVoucherIds().includes(Number(trip.id))&&savedAttachments(trip).length+pendingAttachments(trip.id).length<1)||null;}
    function focusMissingAttachment(trip){billModal.classList.add('hidden');tripBody.querySelectorAll('tr').forEach(row=>row.classList.remove('missing-attachment'));const row=tripBody.querySelector(`[data-voucher-row="${trip.id}"]`);row?.classList.add('missing-attachment');row?.scrollIntoView({block:'center',inline:'nearest'});setTimeout(()=>row?.querySelector('[data-add-attachment]')?.focus(),20);window.AppToast?.(`Add at least one attachment for LR ${trip.lr_no||('SR '+trip.sr_no)}.`,'error',5500);}
    createBillBtn.addEventListener('click',openBill);document.getElementById('billClose').addEventListener('click',closeBill);document.getElementById('billCancel').addEventListener('click',closeBill);billModal.addEventListener('mousedown',e=>{if(e.target===billModal)closeBill();});totalInput.addEventListener('input',updateDraft);
    billForm.addEventListener('keydown',e=>{if(e.key==='Escape'){e.preventDefault();e.stopPropagation();closeBill();return;}if((e.ctrlKey||e.metaKey)&&e.key.toLowerCase()==='s'){e.preventDefault();e.stopPropagation();billForm.requestSubmit();return;}if(e.key!=='Enter'||e.target===remarksInput)return;e.preventDefault();const order=[invoiceDate,totalInput,remarksInput,billSubmit],i=order.indexOf(e.target);if(e.target===invoiceDate&&!invoiceDate.value){invoiceDate.showPicker?.();return;}if(i>=0&&i<order.length-1){order[i+1].focus();order[i+1].select?.();}else if(e.target===billSubmit)billForm.requestSubmit();});
    billForm.addEventListener('submit',async e=>{e.preventDefault();const editing=!!state.editingInvoiceId,freight=Number(totalInput.value||0);if(freight<=0){window.AppToast?.('Enter Customer Freight.','error');totalInput.focus();return;}const missing=missingAttachmentTrip();if(missing){focusMissingAttachment(missing);return;}billSubmit.disabled=true;billSubmit.textContent=editing?'Saving...':'Creating...';const fd=new FormData();fd.append('invoice_date',invoiceDate.value);fd.append('customer_freight',totalInput.value);fd.append('remarks',remarksInput.value||'');const voucherIds=requiredVoucherIds();voucherIds.forEach(id=>pendingAttachments(id).forEach(item=>fd.append(`voucher_attachments[${id}][]`,item.file)));state.removedAttachmentIds.forEach(id=>fd.append('remove_voucher_attachment_ids[]',id));let url=routes.store;if(editing){url=`${routes.base}/${state.editingInvoiceId}`;fd.append('_method','PUT');}else{fd.append('customer_id',state.customerId);fd.append('sales_order_id',state.soId);voucherIds.forEach(id=>fd.append('voucher_ids[]',id));}
        try{const r=await fetch(url,{method:'POST',headers:{Accept:'application/json','X-CSRF-TOKEN':csrf},body:fd}),d=await responseData(r,'Unable to save the bill. Please try again.');if(!r.ok)throw new Error(r.status>=500?'Unable to save the bill. Please try again.':(Object.values(d.errors||{})[0]?.[0]||d.message||'Unable to save bill.'));const invoiceId=d.invoice.id;billModal.classList.add('hidden');state.selected.clear();if(editing){clearEdit();updateUrl();await loadData(false);}else{clearAttachmentDraft();await loadData(false);if(state.order&&Number(state.order.pending_count)===0){state.soId=null;state.order=null;soBtn.dataset.soId='';soBtn.textContent='Select SO';soBtn.classList.add('empty');updateUrl();await loadData(false);}}setStatus(d.message,'ok');window.AppToast?.(d.message||'Bill saved successfully.','success');openPrint(invoiceId,createBillBtn,true);}catch(err){window.AppToast?.(err.message||'Unable to save bill.','error',5500);}finally{billSubmit.disabled=false;billSubmit.innerHTML=state.editingInvoiceId?'Save Changes & Print <span class="kbd">Ctrl+S</span>':'Create Bill & Print <span class="kbd">Ctrl+S</span>';}});

    async function startEdit(id,opener){const inv=state.invoices.find(x=>Number(x.id)===Number(id));if(!inv)return;const previous={customerId:state.customerId,customerName:state.customerName,soId:state.soId,allBills:state.allBills,customerLabel:customerBtn.textContent,soLabel:soBtn.textContent};clearAttachmentDraft();state.editOpener=opener;state.editReturn=previous;state.editingInvoiceId=Number(id);state.allBills=false;state.customerId=Number(inv.customer_id);state.customerName=inv.customer_name||state.customerName;state.soId=Number(inv.sales_order_id);state.selected.clear();customerBtn.dataset.customerId=inv.customer_id;customerBtn.textContent=inv.customer_name||customerBtn.textContent;customerBtn.classList.remove('empty');soBtn.disabled=false;soBtn.dataset.soId=inv.sales_order_id;soBtn.textContent=inv.so_number||'SO';soBtn.classList.remove('empty');updateUrl();const loaded=await loadData(false);if(!loaded){const back=state.editReturn;clearEdit();state.customerId=back.customerId;state.customerName=back.customerName;state.soId=back.soId;state.allBills=!!back.allBills;customerBtn.dataset.customerId=back.customerId||'';customerBtn.textContent=back.customerLabel;customerBtn.classList.toggle('empty',!back.customerId);soBtn.disabled=!back.customerId;soBtn.dataset.soId=back.soId||'';soBtn.textContent=back.soLabel;soBtn.classList.toggle('empty',!back.soId);updateUrl();await loadData(false);setTimeout(()=>opener.focus(),20);return;}tripWrap.scrollTo({top:0,left:0,behavior:'smooth'});setTimeout(()=>createBillBtn.focus(),80);window.AppToast?.(`${inv.bill_no} loaded above. Review entries and choose Edit Bill.`, 'info', 5000);}
    async function cancelEdit(){const opener=state.editOpener,back=state.editReturn;clearEdit();if(back){state.customerId=back.customerId;state.customerName=back.customerName;state.soId=back.soId;state.allBills=!!back.allBills;customerBtn.dataset.customerId=back.customerId||'';customerBtn.textContent=back.customerLabel;customerBtn.classList.toggle('empty',!back.customerId);soBtn.disabled=!back.customerId;soBtn.dataset.soId=back.soId||'';soBtn.textContent=back.soLabel;soBtn.classList.toggle('empty',!back.soId);syncButtons();}updateUrl();await loadData(false);setTimeout(()=>opener?.isConnected?opener.focus():focusFirstPending(),20);}
    cancelEditBtn.addEventListener('click',cancelEdit);
    async function deleteInvoice(id,billNo,button){
        if(!confirm(`Delete ${billNo}?\n\nIts LR / Voucher entries will return to Pending Billing. This Bill Number will NOT be reused automatically.`))return;
        const oldText=button.textContent;button.disabled=true;button.textContent='Deleting...';
        try{
            const r=await fetch(`${routes.base}/${id}`,{method:'DELETE',headers:{Accept:'application/json','X-CSRF-TOKEN':csrf}}),d=await responseData(r,'Unable to delete bill.');
            if(!r.ok)throw new Error(Object.values(d.errors||{})[0]?.[0]||d.message||'Unable to delete bill.');
            if(Number(state.editingInvoiceId)===Number(id)){clearEdit();updateUrl();}
            await loadData(false);
            setStatus(d.message||`${billNo} deleted.`,'ok');
            window.AppToast?.(d.message||`${billNo} deleted.`,'success',5000);
        }catch(err){
            window.AppToast?.(err.message||'Unable to delete bill.','error',6000);
            if(button.isConnected){button.disabled=false;button.textContent=oldText;}
        }
    }

    invoiceBody.addEventListener('click',e=>{const ed=e.target.closest('[data-edit-invoice]');if(ed){startEdit(Number(ed.dataset.editInvoice),ed);return;}const pr=e.target.closest('[data-print-invoice]');if(pr){openPrint(Number(pr.dataset.printInvoice),pr,true);return;}const del=e.target.closest('[data-delete-invoice]');if(del)deleteInvoice(Number(del.dataset.deleteInvoice),del.dataset.billNo||'this bill',del);});
    invoiceBody.addEventListener('keydown',e=>{const ed=e.target.closest('[data-edit-invoice]');if(ed&&e.key==='Enter'){e.preventDefault();startEdit(Number(ed.dataset.editInvoice),ed);return;}const pr=e.target.closest('[data-print-invoice]');if(pr&&e.key==='Enter'){e.preventDefault();openPrint(Number(pr.dataset.printInvoice),pr,true);return;}const del=e.target.closest('[data-delete-invoice]');if(del&&e.key==='Enter'){e.preventDefault();deleteInvoice(Number(del.dataset.deleteInvoice),del.dataset.billNo||'this bill',del);}});

    const printModal=document.getElementById('printModal'),printFrame=document.getElementById('printFrame');let autoPrint=false;
    function openPrint(id,opener,auto=false){state.printOpener=opener;autoPrint=auto;printFrame.src=`${routes.base}/${id}/print?embedded=1`;printModal.classList.remove('hidden');}
    function closePrint(){printModal.classList.add('hidden');printFrame.src='about:blank';autoPrint=false;setTimeout(()=>state.printOpener?.focus?.(),0);}
    printFrame.addEventListener('load',()=>{if(printFrame.src!=='about:blank'){try{printFrame.contentDocument?.addEventListener('keydown',e=>{if(e.key==='Escape'){e.preventDefault();closePrint();}});}catch(e){}if(autoPrint){setTimeout(()=>{try{printFrame.contentWindow.focus();printFrame.contentWindow.print();}catch(e){}},250);autoPrint=false;}}});
    document.getElementById('printNow').addEventListener('click',()=>{try{printFrame.contentWindow.focus();printFrame.contentWindow.print();}catch(e){}});document.getElementById('printClose').addEventListener('click',closePrint);printModal.addEventListener('mousedown',e=>{if(e.target===printModal)closePrint();});
    window.addEventListener('message',e=>{if(e.origin===window.location.origin&&e.data?.type==='xyz-invoice-afterprint'&&!printModal.classList.contains('hidden'))closePrint();});

    document.getElementById('closeBilling').addEventListener('click',()=>window.AppPageExit?.('#nav-sale'));
    window.addEventListener('keydown',e=>{if(!printModal.classList.contains('hidden')){if(e.key==='Escape'){e.preventDefault();e.stopImmediatePropagation();closePrint();}return;}if(!billModal.classList.contains('hidden')){if(e.key==='Escape'){e.preventDefault();e.stopImmediatePropagation();closeBill();}return;}if(e.altKey&&e.key.toLowerCase()==='a'){e.preventDefault();toggleAll();return;}if((e.ctrlKey||e.metaKey)&&e.key.toLowerCase()==='b'){e.preventDefault();openBill();return;}});

    syncBillDateText();syncButtons();loadData(false).then(()=>{if(shortcutSelectionApplied)return;if(state.allBills)setTimeout(()=>allBillsBtn.focus(),30);else if(!state.customerId)setTimeout(()=>customerBtn.focus(),30);else if(!state.soId&&!state.editingInvoiceId)setTimeout(()=>soBtn.focus(),30);else if(!state.editingInvoiceId)setTimeout(()=>focusFirstPending(),30);});
});
</script>
@endpush
