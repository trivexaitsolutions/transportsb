<?php

namespace App\Http\Controllers;

use App\Models\BillNumberSeries;
use App\Models\Company;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Illuminate\Validation\Rule;
use Illuminate\View\View;

class BillNumberSeriesController extends Controller
{
    public function index(Request $request): View
    {
        $search = trim($request->string('search')->toString());

        $items = BillNumberSeries::query()
            ->with('company:id,name')
            ->when($search !== '', function ($query) use ($search) {
                $query->where(function ($q) use ($search) {
                    $q->where('prefix', 'like', '%'.$search.'%')
                        ->orWhere('suffix', 'like', '%'.$search.'%')
                        ->orWhereHas('company', fn ($company) => $company->where('name', 'like', '%'.$search.'%'));
                });
            })
            ->orderBy(
                Company::query()
                    ->select('name')
                    ->whereColumn('companies.id', 'bill_number_series.company_id')
            )
            ->orderBy('id')
            ->paginate(50)
            ->withQueryString();

        $companies = Company::query()->orderBy('name')->get(['id', 'name']);

        return view('masters.bill-number-series', compact('items', 'companies', 'search'));
    }

    public function store(Request $request): RedirectResponse
    {
        BillNumberSeries::query()->create($this->validated($request));

        return back()->with('success', 'Bill Number Series added successfully.');
    }

    public function update(Request $request, BillNumberSeries $series): RedirectResponse
    {
        $series->update($this->validated($request, $series->id));

        return back()->with('success', 'Bill Number Series updated successfully.');
    }

    public function destroy(BillNumberSeries $series): RedirectResponse
    {
        $series->delete();

        return back()->with('success', 'Bill Number Series deleted successfully.');
    }

    private function validated(Request $request, ?int $ignoreId = null): array
    {
        $validated = $request->validate([
            'company_id' => [
                'required',
                'integer',
                Rule::exists('companies', 'id'),
                Rule::unique('bill_number_series', 'company_id')->ignore($ignoreId),
            ],
            'prefix' => ['nullable', 'string', 'max:100'],
            'start_number' => ['required', 'integer', 'min:1', 'max:999999999999'],
            'next_number' => ['required', 'integer', 'min:1', 'max:999999999999'],
            'number_digits' => ['required', 'integer', 'min:1', 'max:12'],
            'suffix' => ['nullable', 'string', 'max:100'],
            'is_active' => ['nullable', 'boolean'],
        ]);

        $start = (int) $validated['start_number'];
        $next = (int) $validated['next_number'];

        if ($next < $start) {
            throw \Illuminate\Validation\ValidationException::withMessages([
                'next_number' => 'Next Number cannot be smaller than Start Number.',
            ]);
        }

        return [
            'company_id' => (int) $validated['company_id'],
            'prefix' => trim((string) ($validated['prefix'] ?? '')),
            'start_number' => $start,
            'next_number' => $next,
            'number_digits' => (int) $validated['number_digits'],
            'suffix' => filled($validated['suffix'] ?? null) ? trim((string) $validated['suffix']) : null,
            'is_active' => $request->boolean('is_active'),
        ];
    }
}
