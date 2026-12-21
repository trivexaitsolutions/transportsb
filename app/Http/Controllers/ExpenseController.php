<?php

namespace App\Http\Controllers;

use App\Models\Bank;
use App\Models\Expense;
use App\Models\ExpenseType;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;
use Illuminate\Validation\Rule;
use Illuminate\View\View;

class ExpenseController extends Controller
{
    public function index(Request $request): View
    {
        $from = $request->input('from_date', now()->startOfMonth()->toDateString());
        $to = $request->input('to_date', now()->toDateString());
        $dateValidator = Validator::make(['from_date' => $from, 'to_date' => $to], [
            'from_date' => ['required', 'date_format:Y-m-d'],
            'to_date' => ['required', 'date_format:Y-m-d', 'after_or_equal:from_date'],
        ]);
        if ($dateValidator->fails()) {
            $from = now()->startOfMonth()->toDateString();
            $to = now()->toDateString();
        }
        $expenses = Expense::query()->with(['type:id,name', 'bank:id,name,company_id'])
            ->whereBetween('expense_date', [$from, $to])
            ->orderByDesc('expense_date')->orderByDesc('id')->paginate(50)->withQueryString();
        $total = Expense::query()->whereBetween('expense_date', [$from, $to])->sum('amount');

        return view('expenses.index', [
            'fromDate' => $from,
            'toDate' => $to,
            'expenses' => $expenses,
            'total' => $total,
            'types' => ExpenseType::query()->orderBy('name')->get(['id', 'name']),
            'banks' => Bank::query()->with('company:id,name')->where('is_active', true)->orderBy('name')->get(),
        ]);
    }

    public function store(Request $request): RedirectResponse
    {
        $data = $this->validated($request);
        $data['created_by'] = $request->user()?->id;
        Expense::query()->create($data);

        return redirect()->route('expenses.index', ['from_date' => $data['expense_date'], 'to_date' => $data['expense_date']])
            ->with('success', 'Expense saved. No Cash in Hand or Bank posting was made.');
    }

    public function update(Request $request, Expense $expense): RedirectResponse
    {
        $data = $this->validated($request);
        $expense->update($data);

        return redirect()->route('expenses.index', ['from_date' => $data['expense_date'], 'to_date' => $data['expense_date']])
            ->with('success', 'Expense updated. No Cash in Hand or Bank posting was made.');
    }

    private function validated(Request $request): array
    {
        $data = $request->validate([
            'expense_date' => ['required', 'date_format:Y-m-d'],
            'expense_type_id' => ['required', 'integer', Rule::exists('expense_types', 'id')],
            'amount' => ['required', 'numeric', 'gt:0', 'decimal:0,2', 'max:9999999999999.99'],
            'payment_method' => ['required', Rule::in(['cash', 'bank'])],
            'bank_id' => ['required_if:payment_method,bank', 'nullable', 'integer', Rule::exists('banks', 'id')->where('is_active', true)],
            'note' => ['nullable', 'string', 'max:5000'],
        ]);
        if ($data['payment_method'] === 'cash') {
            $data['bank_id'] = null;
        }

        return $data;
    }

    public function master(): View
    {
        return view('expenses.master', [
            'types' => ExpenseType::query()->withCount('expenses')->orderBy('name')->paginate(50),
        ]);
    }

    public function storeType(Request $request): RedirectResponse|JsonResponse
    {
        $request->merge(['name' => trim((string) $request->input('name', ''))]);
        $data = $request->validate(['name' => ['required', 'string', 'max:150', Rule::unique('expense_types', 'name')]]);
        $type = ExpenseType::query()->create(['name' => trim($data['name'])]);
        if ($request->expectsJson()) {
            return response()->json(['id' => $type->id, 'name' => $type->name, 'message' => 'Expense type added.'], 201);
        }

        return redirect()->route('expenses.master')->with('success', 'Expense type added.');
    }

    public function updateType(Request $request, ExpenseType $expenseType): RedirectResponse
    {
        $request->merge(['name' => trim((string) $request->input('name', ''))]);
        $data = $request->validate(['name' => ['required', 'string', 'max:150', Rule::unique('expense_types', 'name')->ignore($expenseType->id)]]);
        $expenseType->update(['name' => trim($data['name'])]);

        return redirect()->route('expenses.master')->with('success', 'Expense type updated. Existing expenses remain linked.');
    }
}
