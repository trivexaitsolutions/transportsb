@extends('layouts.app')
@section('title', 'Expense Master | XYZ Transport')
@section('page-nav-target', '#nav-masters')
@push('styles')
<style>
.et-input{height:40px;border:1px solid #94a3b8;padding:0 12px;width:100%;outline:none}.et-overlay{position:fixed;inset:0;z-index:210;background:#0f172a99;display:flex;align-items:center;justify-content:center;padding:15px}.et-overlay.hidden{display:none}
</style>
@endpush
@section('content')
<div class="app-workspace max-w-5xl mx-auto">
    <div class="flex flex-wrap items-center justify-between gap-3 mb-4"><div><h1 class="text-xl font-black">Expense Master</h1><p class="mt-1 text-sm text-slate-500">Expense types can be added or edited. Deletion is not allowed.</p></div><div class="flex gap-2"><a href="{{ route('expenses.index') }}" class="h-10 inline-flex items-center border border-slate-400 px-4 text-sm font-bold">Expense Entry</a><button type="button" id="addType" class="h-10 bg-emerald-800 text-white px-4 text-sm font-bold">+ Add Expense Type</button></div></div>
    <div class="border border-slate-200 bg-white overflow-x-auto">
        <table class="w-full text-sm"><thead class="bg-slate-100 text-xs uppercase"><tr><th class="p-3 text-left">Sr.</th><th class="p-3 text-left">Expense Type</th><th class="p-3 text-right">Expenses Count</th><th class="p-3 text-right">Action</th></tr></thead><tbody>
        @forelse($types as $type)<tr class="border-t border-slate-200"><td class="p-3">{{ ($types->currentPage()-1)*$types->perPage()+$loop->iteration }}</td><td class="p-3 font-bold">{{ $type->name }}</td><td class="p-3 text-right">{{ $type->expenses_count }}</td><td class="p-3 text-right"><button type="button" class="editType text-blue-700 font-bold hover:underline" data-id="{{ $type->id }}" data-name="{{ $type->name }}">Edit</button></td></tr>
        @empty<tr><td colspan="4" class="p-8 text-center text-slate-500">No expense types yet.</td></tr>@endforelse
        </tbody></table>
    </div><div class="mt-4">{{ $types->links() }}</div>
</div>
<div id="typeMasterOverlay" class="et-overlay hidden" role="dialog" aria-modal="true" aria-labelledby="typeMasterTitle"><div class="w-full max-w-md bg-white shadow-2xl"><div class="bg-emerald-950 text-white p-4 flex justify-between items-center"><h2 id="typeMasterTitle" class="font-black">Add Expense Type</h2><button type="button" id="closeTypeMaster" class="text-2xl">×</button></div><form method="POST" id="typeMasterForm" action="{{ route('expenses.types.store') }}" class="p-5 space-y-4">@csrf<div id="typeMasterMethod"></div><label class="block"><span class="block mb-1 text-xs font-black uppercase">Expense Type *</span><input name="name" id="typeMasterName" required maxlength="150" class="et-input" placeholder="Expense type name"></label><div class="flex justify-end gap-2"><button type="button" id="cancelTypeMaster" class="border border-slate-400 px-4 py-2 font-bold">Cancel</button><button class="bg-emerald-800 text-white px-5 py-2 font-bold" type="submit">Save</button></div></form></div></div>
@endsection
@push('scripts')
<script>
document.addEventListener('DOMContentLoaded',()=>{
    const overlay=document.getElementById('typeMasterOverlay'),form=document.getElementById('typeMasterForm'),name=document.getElementById('typeMasterName'),method=document.getElementById('typeMasterMethod');
    const open=(id='',value='')=>{form.action=id?@json(url('/expenses/types'))+'/'+id:@json(route('expenses.types.store'));method.innerHTML=id?'<input type="hidden" name="_method" value="PUT">':'';document.getElementById('typeMasterTitle').textContent=id?'Edit Expense Type':'Add Expense Type';name.value=value;overlay.classList.remove('hidden');name.focus();};
    document.getElementById('addType').addEventListener('click',()=>open());
    document.querySelectorAll('.editType').forEach(btn=>btn.addEventListener('click',()=>open(btn.dataset.id,btn.dataset.name)));
    [document.getElementById('closeTypeMaster'),document.getElementById('cancelTypeMaster')].forEach(btn=>btn.addEventListener('click',()=>overlay.classList.add('hidden')));
    overlay.addEventListener('click',e=>{if(e.target===overlay)overlay.classList.add('hidden');});
    document.addEventListener('keydown',e=>{if(e.key==='Escape'&&!overlay.classList.contains('hidden')){e.preventDefault();e.stopImmediatePropagation();overlay.classList.add('hidden');}});
});
</script>
@endpush
