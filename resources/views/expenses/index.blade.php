@extends('layouts.app')
@section('title', 'Expenses | XYZ Transport')
@section('page-nav-target', '#nav-payments')

@push('styles')
<style>
.ex-card{background:#fff;border:1px solid #cbd5e1}.ex-input{width:100%;height:40px;border:1px solid #94a3b8;background:#fff;padding:0 11px;border-radius:0;outline:none}.ex-input:focus,.ex-textarea:focus{border-color:#047857;box-shadow:0 0 0 2px #d1fae5}.ex-textarea{width:100%;border:1px solid #94a3b8;padding:9px;outline:none;min-height:72px}.ex-table{border-collapse:collapse;width:100%;font-size:13px}.ex-table th{background:#edf2f7;text-align:left;font-size:11px;text-transform:uppercase;padding:10px 12px;border-bottom:1px solid #cbd5e1}.ex-table td{padding:11px 12px;border-bottom:1px solid #e2e8f0}.ex-overlay{position:fixed;inset:0;z-index:200;background:#0f172a99;display:flex;justify-content:center;align-items:center;padding:16px}.ex-overlay.hidden{display:none}.ex-modal{background:#fff;width:min(620px,96vw);max-height:95vh;overflow:auto;box-shadow:0 24px 70px #02061755}.ex-field.hidden{display:none!important}.ex-field>span{display:block;margin-bottom:5px;color:#475569;text-transform:uppercase;font-size:11px;font-weight:900}.ex-btn{height:40px;background:#065f46;color:#fff;padding:0 18px;font-size:13px;font-weight:900}.ex-btn-outline{height:40px;border:1px solid #94a3b8;background:white;padding:0 16px;font-size:13px;font-weight:800}
</style>
@endpush

@section('content')
<div class="app-workspace max-w-[1460px] mx-auto">
    <div class="flex flex-wrap items-end gap-3 mb-4">
        <div class="mr-auto"><h1 class="text-xl font-black">Expense Entry</h1><p class="mt-1 text-sm text-slate-500">Independent expense register. No Cash in Hand or Bank balance posting.</p></div>
        <a href="{{ route('expenses.master') }}" class="ex-btn-outline inline-flex items-center">Expense Master</a>
        <button type="button" id="newExpenseBtn" class="ex-btn">+ New Expense</button>
    </div>
    <form method="GET" action="{{ route('expenses.index') }}" class="ex-card p-4 mb-4 flex flex-wrap items-end gap-3">
        <label class="ex-field"><span>From Date</span><input type="date" name="from_date" class="ex-input" required value="{{ $fromDate }}"></label>
        <label class="ex-field"><span>To Date</span><input type="date" name="to_date" class="ex-input" required value="{{ $toDate }}"></label>
        <button type="submit" class="ex-btn">Filter</button>
        <a href="{{ route('expenses.index') }}" class="ex-btn-outline inline-flex items-center">Reset</a>
        <div class="ml-auto"><span class="block text-xs font-black uppercase text-slate-500">Filtered Total</span><strong class="text-xl">₹{{ number_format((float)$total, 2) }}</strong></div>
    </form>
    <div class="ex-card overflow-x-auto">
        <table class="ex-table">
            <thead><tr><th>Sr.</th><th>Date</th><th>Expense Type</th><th class="text-right">Amount</th><th>Payment Method</th><th>Bank</th><th>Note</th><th class="text-right">Action</th></tr></thead>
            <tbody>
            @forelse($expenses as $expense)
                <tr>
                    <td>{{ ($expenses->currentPage()-1)*$expenses->perPage()+$loop->iteration }}</td>
                    <td class="font-bold whitespace-nowrap">{{ $expense->expense_date?->format('d-m-Y') }}</td>
                    <td>{{ $expense->type?->name }}</td>
                    <td class="text-right font-black whitespace-nowrap">₹{{ number_format((float)$expense->amount,2) }}</td>
                    <td>{{ strtoupper($expense->payment_method) }}</td>
                    <td>{{ $expense->bank?->name ?? '—' }}</td>
                    <td class="max-w-64 break-words">{{ $expense->note ?: '—' }}</td>
                    <td class="text-right"><button type="button" data-edit-expense="{{ $expense->id }}" class="font-bold text-blue-700 hover:underline">Edit</button></td>
                </tr>
            @empty
                <tr><td colspan="8" class="text-center text-slate-500 py-10">No expenses for selected dates.</td></tr>
            @endforelse
            </tbody>
        </table>
    </div>
    <div class="mt-4">{{ $expenses->links() }}</div>
</div>

<div id="expenseOverlay" class="ex-overlay hidden" role="dialog" aria-modal="true" aria-labelledby="expenseModalTitle">
    <div class="ex-modal">
        <div class="flex items-center justify-between bg-emerald-950 text-white px-5 py-3"><h2 class="font-black" id="expenseModalTitle">New Expense</h2><button type="button" data-close-expense class="text-2xl" aria-label="Close">×</button></div>
        <form id="expenseForm" method="POST" action="{{ route('expenses.store') }}" class="p-5 space-y-4">@csrf
            <input type="hidden" name="_modal" value="expense"><input type="hidden" name="_editing_id" id="expenseEditingId"><div id="expenseMethod"></div>
            <label class="ex-field block"><span>Expense Date *</span><input id="expenseDate" class="ex-input" type="date" name="expense_date" value="{{ old('expense_date', now()->toDateString()) }}" required></label>
            <div class="ex-field">
                <div class="mb-1 flex items-center justify-between"><span class="text-[11px] font-black text-slate-600 uppercase">Expense Type *</span><button type="button" id="quickAddType" class="border border-emerald-700 bg-emerald-50 text-emerald-800 px-3 h-8 font-black" title="Add Expense Type">+ Add Type</button></div>
                <select name="expense_type_id" id="expenseType" class="ex-input" required>
                    <option value="">Select expense type</option>
                    @foreach($types as $type)<option value="{{ $type->id }}">{{ $type->name }}</option>@endforeach
                </select>
            </div>
            <label class="ex-field block"><span>Amount (₹) *</span><input id="expenseAmount" type="number" min="0.01" step="0.01" name="amount" class="ex-input" required placeholder="0.00"></label>
            <div class="ex-field"><span>Payment Method *</span><div class="flex gap-6 border border-slate-200 p-3 font-bold text-sm"><label><input type="radio" name="payment_method" value="cash" checked> Cash</label><label><input type="radio" name="payment_method" value="bank"> Bank</label></div></div>
            <label class="ex-field block hidden" id="bankField"><span>Select Bank *</span><select id="expenseBank" name="bank_id" class="ex-input"><option value="">Select Bank</option>
                @foreach($banks as $bank)<option value="{{ $bank->id }}">{{ $bank->name }}{{ $bank->company ? ' — '.$bank->company->name : '' }}</option>@endforeach
            </select></label>
            <label class="ex-field block"><span>Note (Optional)</span><textarea id="expenseNote" name="note" class="ex-textarea" maxlength="5000" placeholder="Optional remarks"></textarea></label>
            <div class="border-l-4 border-amber-500 bg-amber-50 px-3 py-2 text-xs font-semibold text-amber-900">Payment method is for reference only. Saving does not change any cash or bank balance.</div>
            <div class="flex justify-end gap-2"><button type="button" data-close-expense class="ex-btn-outline">Cancel</button><button class="ex-btn" type="submit">Save Expense</button></div>
        </form>
    </div>
</div>

<div id="typeOverlay" class="ex-overlay hidden" style="z-index:220" role="dialog" aria-modal="true" aria-labelledby="typeModalTitle">
    <div class="ex-modal" style="width:min(460px,96vw)">
        <div class="flex items-center justify-between bg-emerald-950 text-white px-5 py-3"><h2 class="font-black" id="typeModalTitle">Add Expense Type</h2><button type="button" data-close-type class="text-2xl" aria-label="Close">×</button></div>
        <form id="quickTypeForm" class="p-5 space-y-4">
            <label class="ex-field block"><span>Expense Type Name *</span><input id="newTypeName" class="ex-input" type="text" maxlength="150" required placeholder="e.g. Parking Charges"></label>
            <div id="typeError" class="text-xs text-red-700 font-bold" aria-live="polite"></div>
            <div class="flex justify-end gap-2"><button type="button" class="ex-btn-outline" data-close-type>Cancel</button><button type="submit" id="saveTypeBtn" class="ex-btn">Save Type</button></div>
        </form>
    </div>
</div>
@endsection

@push('scripts')
<script>
document.addEventListener('DOMContentLoaded',()=>{
    const expenseOverlay=document.getElementById('expenseOverlay'),typeOverlay=document.getElementById('typeOverlay');
    const form=document.getElementById('expenseForm'),method=document.getElementById('expenseMethod'),bankField=document.getElementById('bankField'),bank=document.getElementById('expenseBank');
    const entries=@json($expenses->items());
    const storeUrl=@json(route('expenses.store'));
    const updateBase=@json(url('/expenses'));
    const typeStore=@json(route('expenses.types.store'));
    function syncBank(){const isBank=form.querySelector('[name="payment_method"]:checked')?.value==='bank';bankField.classList.toggle('hidden',!isBank);bank.required=isBank;if(!isBank)bank.value='';}
    function openForm(expense=null){
        form.reset();form.action=expense?updateBase+'/'+expense.id:storeUrl;method.innerHTML=expense?'<input type="hidden" name="_method" value="PUT">':'';
        document.getElementById('expenseEditingId').value=expense?.id??'';
        document.getElementById('expenseModalTitle').textContent=expense?'Edit Expense':'New Expense';
        document.getElementById('expenseDate').value=expense?expense.expense_date.slice(0,10):@json(now()->toDateString());
        document.getElementById('expenseType').value=expense?.expense_type_id??'';
        document.getElementById('expenseAmount').value=expense?.amount??'';
        form.querySelector('[name="payment_method"][value="'+(expense?.payment_method||'cash')+'"]').checked=true;
        document.getElementById('expenseNote').value=expense?.note??'';
        syncBank();if(expense?.payment_method==='bank')bank.value=expense.bank_id??'';
        expenseOverlay.classList.remove('hidden');document.getElementById('expenseType').focus();
    }
    document.getElementById('newExpenseBtn').addEventListener('click',()=>openForm());
    document.querySelectorAll('[data-edit-expense]').forEach(btn=>btn.addEventListener('click',()=>{const expense=entries.find(x=>String(x.id)===btn.dataset.editExpense);if(expense)openForm(expense);}));
    document.querySelectorAll('[data-close-expense]').forEach(btn=>btn.addEventListener('click',()=>expenseOverlay.classList.add('hidden')));
    form.querySelectorAll('[name="payment_method"]').forEach(el=>el.addEventListener('change',syncBank));
    document.getElementById('quickAddType').addEventListener('click',()=>{document.getElementById('quickTypeForm').reset();document.getElementById('typeError').textContent='';typeOverlay.classList.remove('hidden');document.getElementById('newTypeName').focus();});
    document.querySelectorAll('[data-close-type]').forEach(btn=>btn.addEventListener('click',()=>typeOverlay.classList.add('hidden')));
    document.getElementById('quickTypeForm').addEventListener('submit',async e=>{
        e.preventDefault();const name=document.getElementById('newTypeName').value.trim(),error=document.getElementById('typeError'),btn=document.getElementById('saveTypeBtn');
        if(!name){error.textContent='Enter a type name.';return;}
        btn.disabled=true;error.textContent='';
        try{
            const response=await fetch(typeStore,{method:'POST',headers:{'Content-Type':'application/json','Accept':'application/json','X-CSRF-TOKEN':document.querySelector('meta[name="csrf-token"]').content},body:JSON.stringify({name})});
            const result=await response.json();
            if(!response.ok)throw new Error(Object.values(result.errors||{})[0]?.[0]||result.message||'Cannot save type.');
            const option=new Option(result.name,result.id);document.getElementById('expenseType').add(option);document.getElementById('expenseType').value=result.id;
            typeOverlay.classList.add('hidden');window.AppToast?.('Expense type added.','success');
        }catch(err){error.textContent=err.message||'Unable to save type.';}finally{btn.disabled=false;}
    });
    [expenseOverlay,typeOverlay].forEach(overlay=>overlay.addEventListener('click',e=>{if(e.target===overlay)overlay.classList.add('hidden');}));
    document.addEventListener('keydown',e=>{if(e.key==='Escape'){if(!typeOverlay.classList.contains('hidden')){e.preventDefault();e.stopImmediatePropagation();typeOverlay.classList.add('hidden');}else if(!expenseOverlay.classList.contains('hidden')){e.preventDefault();e.stopImmediatePropagation();expenseOverlay.classList.add('hidden');}}});
    @if($errors->any() && old('_modal')==='expense')
        const oldEditId=@json(old('_editing_id'));
        const oldExpense=entries.find(x=>String(x.id)===String(oldEditId));
        openForm(oldExpense|| (oldEditId?{id:oldEditId,expense_date:@json(old('expense_date',now()->toDateString())),payment_method:'cash'}:null));
        document.getElementById('expenseDate').value=@json(old('expense_date',now()->toDateString()));
        document.getElementById('expenseType').value=@json(old('expense_type_id'));
        document.getElementById('expenseAmount').value=@json(old('amount'));
        form.querySelector('[name="payment_method"][value="'+@json(old('payment_method','cash'))+'"]')?.click();
        document.getElementById('expenseBank').value=@json(old('bank_id'));
        document.getElementById('expenseNote').value=@json(old('note'));
    @endif
});
</script>
@endpush
