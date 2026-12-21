@extends('layouts.app')
@section('title', $title.' | XYZ Transport')
@section('page-nav-target', '#nav-payments')

@push('styles')
<style>
.payment-workspace{min-height:calc(100vh - 56px);background:#f8fafc;padding:16px}.payment-panel{border:1px solid #cbd5e1;background:#fff;box-shadow:0 1px 2px rgba(15,23,42,.05)}.payment-head{display:flex;align-items:center;justify-content:space-between;gap:12px;border-bottom:1px solid #cbd5e1;background:#f8fafc;padding:11px 14px}.payment-head h1{font-size:17px;font-weight:900}.payment-head p{font-size:11px;font-weight:600;color:#64748b}.payment-head-actions{display:flex;align-items:center;gap:8px}.add-payment-btn{height:34px;border:1px solid #047857;background:#08765b;color:#fff;padding:0 14px;font-size:11px;font-weight:900;white-space:nowrap}.add-payment-btn:focus{outline:none;box-shadow:0 0 0 2px #a7f3d0}.close-workspace-btn{height:34px;width:34px;border:1px solid #cbd5e1;background:#fff;font-weight:900}.history-head{display:flex;align-items:end;gap:9px;flex-wrap:wrap;padding:10px 12px;border-bottom:1px solid #cbd5e1;background:#f8fafc}.filter-field{min-width:140px}.filter-field.party-filter{min-width:250px}.filter-field label{display:block;margin-bottom:4px;font-size:10px;font-weight:900;text-transform:uppercase;color:#475569}.pay-input{width:100%;height:38px;border:1px solid #94a3b8;background:#fff;padding:0 9px;font-size:12px;font-weight:700;outline:none}.pay-input:focus{border-color:#047857;box-shadow:0 0 0 2px #d1fae5}.filter-party-selector{position:relative;text-align:left;padding-right:30px;white-space:nowrap;overflow:hidden;text-overflow:ellipsis}.filter-party-selector:after{content:'⌄';position:absolute;right:10px;top:50%;transform:translateY(-53%);color:#475569;font-size:14px}.filter-party-selector.empty{color:#475569;font-weight:700}.filter-btn{height:36px;border:1px solid #94a3b8;background:#fff;padding:0 13px;font-size:11px;font-weight:900}.filter-btn.primary{border-color:#047857;background:#ecfdf5;color:#065f46}.history-summary{margin-left:auto;text-align:right;font-size:11px;font-weight:800;color:#475569}.history-summary b{display:block;font-size:16px;color:#0f172a}.payment-table-wrap{overflow:auto}.payment-table{width:100%;min-width:1280px;border-collapse:collapse;font-size:12px}.payment-table th{height:32px;border-right:1px solid #aebccd;border-bottom:1px solid #94a3b8;background:#dfe7f1;padding:5px 7px;text-align:left;font-size:10px;font-weight:900;text-transform:uppercase;white-space:nowrap}.payment-table td{height:36px;border-right:1px solid #e2e8f0;border-bottom:1px solid #e2e8f0;padding:6px 7px;font-weight:650;vertical-align:middle}.payment-table tr:hover td{background:#f8fafc}.money{text-align:right;font-weight:900!important;white-space:nowrap}.receipt-link{color:#1d4ed8;font-weight:900;text-decoration:underline}.party-ledger-link{color:#0f4ca8;font-weight:900;text-decoration:underline;text-underline-offset:2px}.party-ledger-link:hover{color:#047857}.receipt-print-link{border:0;background:transparent;color:#1d4ed8;font-size:11px;font-weight:900;text-decoration:underline;cursor:pointer}.delete-payment{border:0;background:transparent;color:#b91c1c;font-size:11px;font-weight:900}.empty-row{padding:24px!important;text-align:center;color:#94a3b8}.pagination-bar{display:flex;align-items:center;justify-content:space-between;gap:12px;padding:9px 12px;background:#f8fafc}.pagination-link{border:1px solid #94a3b8;background:#fff;padding:6px 11px;font-size:11px;font-weight:800}.pagination-link.disabled{opacity:.45;pointer-events:none}

.payment-modal-backdrop{position:fixed;inset:0;z-index:240;background:rgba(15,23,42,.58);display:flex;align-items:center;justify-content:center;padding:16px}.payment-modal-backdrop.hidden{display:none!important}.payment-modal{width:min(760px,96vw);max-height:94vh;overflow:auto;background:#fff;border:1px solid #64748b;box-shadow:0 24px 70px rgba(15,23,42,.35)}.payment-modal-head{display:flex;align-items:center;justify-content:space-between;background:#055b46;color:#fff;padding:11px 15px}.payment-modal-head h2{font-size:15px;font-weight:900}.payment-modal-close{height:28px;width:28px;border:0;background:transparent;color:#fff;font-size:21px;font-weight:900;line-height:1}.payment-modal-body{padding:14px}.payment-entry-grid{display:grid;grid-template-columns:1.6fr 1fr;gap:10px}.pay-field.full{grid-column:1/-1}.pay-field label{display:block;margin-bottom:4px;font-size:10px;font-weight:900;text-transform:uppercase;color:#475569}.pay-field-label{display:flex;align-items:center;justify-content:space-between;gap:8px;margin-bottom:4px}.pay-field-label label{margin-bottom:0}.party-outstanding{display:inline-flex;align-items:center;gap:4px;border:1px solid #f59e0b;background:#fffbeb;color:#92400e;padding:3px 7px;font-size:10px;font-weight:900;white-space:nowrap}.party-outstanding.empty{border-color:#cbd5e1;background:#f8fafc;color:#64748b}.party-outstanding b{font-size:11px}.pay-file{padding:7px 6px;font-size:11px}.payment-modal-actions{display:flex;justify-content:flex-end;gap:8px;margin-top:14px;padding-top:12px;border-top:1px solid #e2e8f0}.modal-btn{height:36px;border:1px solid #94a3b8;background:#fff;padding:0 15px;font-size:11px;font-weight:900}.modal-btn.primary{border-color:#047857;background:#08765b;color:#fff}.payment-help{margin-top:9px;font-size:10px;font-weight:700;color:#64748b}.party-selector-btn{width:100%;height:38px;border:1px solid #94a3b8;background:#fff;padding:0 34px 0 9px;font-size:12px;font-weight:800;text-align:left;outline:none;position:relative}.party-selector-btn:after{content:'⌄';position:absolute;right:10px;top:50%;transform:translateY(-53%);color:#475569;font-size:14px}.party-selector-btn.empty{color:#64748b;font-weight:700}.party-selector-btn:focus{border-color:#047857;box-shadow:0 0 0 2px #d1fae5;background:#ecfdf5}.bill-field.hidden{display:none}.bill-summary{grid-column:1/-1;display:grid;grid-template-columns:repeat(3,1fr);gap:8px;border:1px solid #cbd5e1;background:#f8fafc;padding:9px}.bill-summary.hidden{display:none}.bill-summary small{display:block;font-size:9px;font-weight:900;text-transform:uppercase;color:#64748b}.bill-summary b{font-size:13px;color:#0f172a}.validation-box{margin-bottom:12px;border:1px solid #fecaca;background:#fef2f2;padding:9px 11px;color:#991b1b;font-size:11px;font-weight:700}.conditional-field.hidden{display:none}.cheque-status-select{height:30px;border:1px solid #94a3b8;background:#fff;padding:0 6px;font-size:11px;font-weight:800}.status-deposited{color:#92400e}.status-cleared{color:#047857}.posted-note{display:block;margin-top:2px;font-size:9px;font-weight:800;color:#64748b}

.receipt-print-backdrop{position:fixed;inset:0;z-index:285;background:rgba(15,23,42,.66);display:flex;align-items:center;justify-content:center;padding:18px}.receipt-print-backdrop.hidden{display:none!important}.receipt-print-modal{width:min(980px,96vw);height:min(92vh,900px);background:#fff;border:1px solid #475569;box-shadow:0 24px 80px rgba(15,23,42,.38);display:flex;flex-direction:column}.receipt-print-head{height:46px;flex:0 0 46px;display:flex;align-items:center;gap:8px;padding:0 12px;background:#055b46;color:#fff}.receipt-print-head h2{font-size:14px;font-weight:900}.receipt-print-actions{margin-left:auto;display:flex;gap:7px}.receipt-print-actions button{height:30px;border:1px solid rgba(255,255,255,.65);background:#fff;color:#064e3b;padding:0 12px;font-size:11px;font-weight:900}.receipt-print-actions .close{width:31px;padding:0;background:transparent;color:#fff}.receipt-print-frame{width:100%;height:100%;border:0;background:#e5e7eb}

@media(max-width:850px){.payment-workspace{padding:8px}.history-summary{width:100%;margin-left:0;text-align:left}.payment-entry-grid{grid-template-columns:1fr}}@media(max-width:560px){.payment-head{align-items:flex-start}.payment-head-actions{flex-wrap:wrap;justify-content:flex-end}.filter-field,.filter-field.party-filter{width:100%}}
</style>
@endpush

@section('content')
<div class="app-workspace payment-workspace" id="paymentWorkspace">
    <section class="payment-panel">
        <div class="payment-head">
            <div>
                <h1>{{ $title }}</h1>
                <p>{{ $paymentType === 'customer' ? 'Customer receipt can be kept On Account or adjusted against a pending bill.' : 'Supplier payment can be kept On Account or adjusted against a pending supplier bill / LR.' }}</p>
            </div>
            <div class="payment-head-actions">
                <button type="button" id="openPaymentModal" class="add-payment-btn">{{ $paymentType === 'customer' ? '+ Add Receipt' : '+ Add Payment' }}</button>
                <button type="button" id="closePaymentWorkspace" class="close-workspace-btn">×</button>
            </div>
        </div>

        <div class="history-head">
            <form id="paymentFilterForm" method="GET" action="{{ $indexRoute }}" class="contents">
                <div class="filter-field">
                    <label for="fromDate">From Date</label>
                    <input id="fromDate" name="from_date" type="date" value="{{ $fromDate }}" class="pay-input">
                </div>
                <div class="filter-field">
                    <label for="toDate">To Date</label>
                    <input id="toDate" name="to_date" type="date" value="{{ $toDate }}" class="pay-input">
                </div>
                @php($selectedFilterParty = $parties->firstWhere('id', $selectedPartyId))
                <div class="filter-field party-filter">
                    <label for="filterPartyButton">{{ $partyLabel }}</label>
                    <input id="filterParty" type="hidden" name="{{ $partyField }}" value="{{ $selectedPartyId ?: '' }}">
                    <button
                        type="button"
                        id="filterPartyButton"
                        class="pay-input filter-party-selector {{ $selectedFilterParty ? '' : 'empty' }}"
                    >
                        <span id="filterPartyText">
                            {{ $selectedFilterParty
                                ? $selectedFilterParty->name.($selectedFilterParty->code ? ' ('.$selectedFilterParty->code.')' : '')
                                : 'All '.$partyLabel
                            }}
                        </span>
                    </button>
                </div>
                <div class="filter-field">
                    <label for="filterMode">Payment Mode</label>
                    <select id="filterMode" name="payment_mode" class="pay-input">
                        <option value="">All Modes</option>
                        @foreach($paymentModes as $modeOption)
                            <option value="{{ $modeOption }}" @selected($modeFilter === $modeOption)>{{ $modeOption }}</option>
                        @endforeach
                    </select>
                </div>
                <div class="filter-field">
                    <label for="filterChequeStatus">Cheque Status</label>
                    <select id="filterChequeStatus" name="cheque_status" class="pay-input">
                        <option value="">All Cheque Status</option>
                        <option value="deposited" @selected($chequeStatusFilter === 'deposited')>Deposited / Uncleared</option>
                        <option value="cleared" @selected($chequeStatusFilter === 'cleared')>Cleared</option>
                    </select>
                </div>
                <button type="submit" class="filter-btn primary">Apply</button>
                <a href="{{ $indexRoute }}" class="filter-btn flex items-center">Reset</a>
            </form>
            <div class="history-summary">
                {{ $paymentType === 'customer' ? 'Shown Receipt Total' : 'Shown Payment Total' }}
                <b>₹{{ number_format($totalAmount, 2) }}</b>
            </div>
        </div>

        <div class="payment-table-wrap">
            <table class="payment-table">
                <thead>
                    <tr>
                        <th style="width:55px">Sr</th>
                        <th style="width:115px">Date</th>
                        <th>{{ $partyLabel }}</th>
                        <th style="width:190px">Company</th>
                        <th style="width:190px">Payment Against</th>
                        <th style="width:140px;text-align:right">{{ $paymentType === 'customer' ? 'Gross Amount' : 'Amount' }}</th>
                        @if($paymentType === 'customer')
                        <th style="width:125px;text-align:right">TDS</th>
                        <th style="width:140px;text-align:right">Net Receipt</th>
                        @endif
                        <th style="width:125px">Mode</th>
                        <th style="width:150px">Bank</th>
                        <th style="width:145px">Cheque Status</th>
                        <th style="width:170px">Reference</th>
                        <th style="width:130px">Receipt</th>
                        <th>Remarks</th>
                        @if($paymentType === 'customer')<th style="width:70px;text-align:center">Print</th>@endif
                        <th style="width:80px;text-align:center">Delete</th>
                    </tr>
                </thead>
                <tbody>
                    <?php if ($payments->count() > 0): ?>
                        <?php foreach ($payments as $paymentIndex => $payment): ?>
                            <?php
                                $rowCompany = $payment->company
                                    ?? ($paymentType === 'customer'
                                        ? optional($payment->invoiceBatch)->company
                                        : optional($payment->voucher)->company)
                                    ?? optional($payment->bank)->company;

                                $party = $payment->{$partyRelation};
                                $isAgainstBill = ($payment->payment_type ?? 'on_account') === 'against_bill';
                                $isCustomerRow = $paymentType === 'customer';
                                $isChequeRow = strtolower((string) $payment->payment_mode) === 'cheque';
                            ?>
                            <tr>
                                <td class="text-center font-bold">{{ ($payments->firstItem() ?? 1) + $paymentIndex }}</td>
                                <td class="whitespace-nowrap">{{ $payment->payment_date?->format('d-m-Y') }}</td>

                                <td>
                                    <?php if ($isCustomerRow && $payment->customer): ?>
                                        <a class="party-ledger-link"
                                           href="{{ route('ledgers.customers.index', ['customer_id' => $payment->customer_id]) }}"
                                           title="Open Customer Ledger">
                                            {{ $payment->customer->name }}
                                            <?php if ($payment->customer->code): ?>
                                                <span class="ml-1 text-[10px]">({{ $payment->customer->code }})</span>
                                            <?php endif; ?>
                                        </a>
                                    <?php else: ?>
                                        <b>{{ $party?->name ?? '-' }}</b>
                                        <?php if ($party?->code): ?>
                                            <span class="ml-1 text-[10px] text-slate-500">({{ $party->code }})</span>
                                        <?php endif; ?>
                                    <?php endif; ?>
                                </td>

                                <td><b>{{ $rowCompany?->name ?: '-' }}</b></td>

                                <td>
                                    <?php if ($isAgainstBill): ?>
                                        <b>Against Bill</b><br>
                                        <span class="text-[10px] text-slate-500">
                                            <?php if ($isCustomerRow): ?>
                                                {{ $payment->invoiceBatch?->bill_no ?: '-' }}
                                            <?php else: ?>
                                                {{ $payment->voucher?->lr_no ?: ($payment->voucher?->sr_no ? 'SR-'.$payment->voucher->sr_no : '-') }}
                                            <?php endif; ?>
                                        </span>
                                    <?php else: ?>
                                        <b>On Account</b>
                                    <?php endif; ?>
                                </td>

                                <td class="money">₹{{ number_format((float) $payment->amount, 2) }}</td>

                                <?php if ($isCustomerRow): ?>
                                    <td class="money">
                                        <?php if ((float)($payment->tds_percent ?? 0) > 0): ?>
                                            {{ rtrim(rtrim(number_format((float)$payment->tds_percent, 2, '.', ''), '0'), '.') }}%<br>
                                            <span class="text-[10px] text-slate-500">₹{{ number_format((float)($payment->tds_amount ?? 0), 2) }}</span>
                                        <?php else: ?>
                                            <span class="text-slate-400">-</span>
                                        <?php endif; ?>
                                    </td>
                                    <td class="money">₹{{ number_format((float)($payment->net_amount ?? $payment->amount), 2) }}</td>
                                <?php endif; ?>

                                <td>{{ $payment->payment_mode ?: '-' }}</td>

                                <td>
                                    {{ $payment->bank
                                        ? (($payment->bank->company?->name ? $payment->bank->company->name.' · ' : '').$payment->bank->name)
                                        : '-' }}
                                </td>

                                <td>
                                    <?php if ($isChequeRow): ?>
                                        <form method="POST"
                                              action="{{ route($chequeStatusRouteName, $payment) }}"
                                              class="inline"
                                              data-cheque-status-form>
                                            @csrf
                                            @method('PATCH')
                                            <select name="cheque_status"
                                                    class="cheque-status-select {{ $payment->cheque_status === 'cleared' ? 'status-cleared' : 'status-deposited' }}"
                                                    onchange="this.form.submit()">
                                                <option value="deposited" {{ ($payment->cheque_status ?? 'deposited') === 'deposited' ? 'selected' : '' }}>Deposited</option>
                                                <option value="cleared" {{ $payment->cheque_status === 'cleared' ? 'selected' : '' }}>Cleared</option>
                                            </select>
                                            <span class="posted-note">{{ $payment->cheque_status === 'cleared' ? 'Posted to ledger/bank' : 'Not posted yet' }}</span>
                                        </form>
                                    <?php else: ?>
                                        <span class="text-slate-400">-</span>
                                    <?php endif; ?>
                                </td>

                                <td>{{ $payment->reference ?: '-' }}</td>

                                <td>
                                    <?php if ($payment->attachment_path): ?>
                                        <a class="receipt-link"
                                           href="{{ route($attachmentRouteName, $payment) }}"
                                           target="_blank"
                                           rel="noopener">View Receipt</a>
                                    <?php else: ?>
                                        <span class="text-slate-400">-</span>
                                    <?php endif; ?>
                                </td>

                                <td>{{ $payment->remarks ?: '-' }}</td>

                                <?php if ($isCustomerRow): ?>
                                    <td class="text-center">
                                        <button type="button"
                                                class="receipt-print-link"
                                                data-customer-receipt-print
                                                data-print-url="{{ route('payments.customers.print', $payment) }}">Print</button>
                                    </td>
                                <?php endif; ?>

                                <td class="text-center">
                                    <form method="POST"
                                          action="{{ route($destroyRouteName, $payment) }}"
                                          data-delete-payment-form>
                                        @csrf
                                        @method('DELETE')
                                        <button type="submit" class="delete-payment">Delete</button>
                                    </form>
                                </td>
                            </tr>
                        <?php endforeach; ?>
                    <?php else: ?>
                        <tr>
                            <td colspan="{{ $paymentType === 'customer' ? 16 : 13 }}" class="empty-row">
                                No {{ $paymentType === 'customer' ? 'receipts' : 'payments' }} found for the selected filters.
                            </td>
                        </tr>
                    <?php endif; ?>
                </tbody>
            </table>
        </div>

        <div class="pagination-bar">
            <div class="text-[11px] font-bold text-slate-500">{{ $payments->total() }} {{ $paymentType === 'customer' ? 'receipt(s)' : 'payment(s)' }}</div>
            <div class="flex gap-2">
                <a href="{{ $payments->previousPageUrl() ?: '#' }}" class="pagination-link {{ $payments->onFirstPage() ? 'disabled' : '' }}">← Previous</a>
                <span class="flex items-center px-2 text-[11px] font-bold">Page {{ $payments->currentPage() }} / {{ max(1, $payments->lastPage()) }}</span>
                <a href="{{ $payments->nextPageUrl() ?: '#' }}" class="pagination-link {{ $payments->hasMorePages() ? '' : 'disabled' }}">Next →</a>
            </div>
        </div>
    </section>
</div>

<div id="paymentModalBackdrop" class="payment-modal-backdrop hidden" role="dialog" aria-modal="true" aria-labelledby="paymentModalTitle">
    <div class="payment-modal">
        <div class="payment-modal-head">
            <h2 id="paymentModalTitle">Add {{ $title }}</h2>
            <button type="button" id="closePaymentModal" class="payment-modal-close" aria-label="Close">×</button>
        </div>
        <div class="payment-modal-body">
            @if($errors->any())
                <div class="validation-box">
                    {{ $errors->first() }}
                </div>
            @endif

            <form id="paymentEntryForm" method="POST" action="{{ $storeRoute }}" enctype="multipart/form-data">
                @csrf
                <div class="payment-entry-grid">
                    <div class="pay-field">
                        <div class="pay-field-label">
                            <label for="partySelectorBtn">{{ $partyLabel }} *</label>
                            <span id="partyOutstanding" class="party-outstanding empty">Outstanding <b>—</b></span>
                        </div>
                        <input id="partyId" type="hidden" name="{{ $partyField }}" value="{{ old($partyField, $selectedPartyId) }}">
                        <select id="partyOptionsSource" class="hidden" tabindex="-1" aria-hidden="true">
                            <option value="">Select {{ $partyLabel }}</option>
                            @foreach($parties as $party)
                                <option value="{{ $party->id }}" @selected((string) old($partyField, $selectedPartyId) === (string) $party->id)>{{ $party->name }}{{ $party->code ? ' ('.$party->code.')' : '' }}</option>
                            @endforeach
                        </select>
                        <button type="button" id="partySelectorBtn" class="party-selector-btn empty" data-party-selector data-party-type="{{ $paymentType === 'customer' ? 'customers' : 'suppliers' }}" data-party-title="Select {{ $partyLabel }}">
                            Select {{ $partyLabel }}
                        </button>
                    </div>
                    <div class="pay-field">
                        <label for="paymentAgainst">Payment Against *</label>
                        <select id="paymentAgainst" name="payment_type" class="pay-input" required>
                            <option value="on_account" @selected(old('payment_type', 'on_account') === 'on_account')>On Account</option>
                            <option value="against_bill" @selected(old('payment_type') === 'against_bill')>Against Bill</option>
                        </select>
                    </div>
                    <div id="billFieldWrap" class="pay-field full bill-field hidden">
                        <label for="allocationId">{{ $paymentType === 'customer' ? 'Pending Bill' : 'Pending Supplier Bill / LR' }} *</label>
                        <select id="allocationId" name="{{ $paymentType === 'customer' ? 'invoice_batch_id' : 'voucher_id' }}" class="pay-input">
                            <option value="">{{ $paymentType === 'customer' ? 'Select Pending Bill' : 'Select Pending Supplier Bill / LR' }}</option>
                        </select>
                    </div>
                    <div id="billSummary" class="bill-summary hidden">
                        <div><small>{{ $paymentType === 'customer' ? 'Bill Amount' : 'Supplier Freight' }}</small><b id="billTotal">₹0.00</b></div>
                        <div><small>Already Paid</small><b id="billPaid">₹0.00</b></div>
                        <div><small>Pending</small><b id="billPending">₹0.00</b></div>
                    </div>
                    <div class="pay-field">
                        <label for="paymentDate">{{ $paymentType === 'customer' ? 'Receipt Date' : 'Payment Date' }} *</label>
                        <input id="paymentDate" name="payment_date" type="date" value="{{ old('payment_date', now()->toDateString()) }}" class="pay-input" required>
                    </div>
                    <div class="pay-field">
                        <label for="paymentAmount">Amount *</label>
                        <input id="paymentAmount" name="amount" type="number" min="0.01" step="0.01" value="{{ old('amount') }}" class="pay-input money" placeholder="0.00" required>
                    </div>
                    @if($paymentType === 'customer')
                    <div id="tdsFieldWrap" class="pay-field conditional-field hidden">
                        <label for="tdsPercent">TDS %</label>
                        <input id="tdsPercent" name="tds_percent" type="number" min="0" max="100" step="0.01" value="{{ old('tds_percent', 0) }}" class="pay-input money" placeholder="0">
                    </div>
                    <div id="netReceiptWrap" class="pay-field conditional-field hidden">
                        <label for="netReceiptAmount">Net Receipt</label>
                        <input id="netReceiptAmount" type="text" class="pay-input money bg-slate-100" value="₹0.00" readonly tabindex="-1">
                        <div class="mt-1 text-[10px] font-bold text-slate-500">TDS Amount: <span id="tdsAmountText">₹0.00</span></div>
                    </div>
                    @endif
                    <div class="pay-field">
                        <label for="paymentMode">Payment Mode *</label>
                        <select id="paymentMode" name="payment_mode" class="pay-input" required>
                            <option value="">Select Mode</option>
                            @foreach($paymentModes as $mode)
                                <option value="{{ $mode }}" @selected(old('payment_mode') === $mode)>{{ $mode }}</option>
                            @endforeach
                        </select>
                    </div>
                    <div id="companyFieldWrap" class="pay-field">
                        <label for="paymentCompany">Company *</label>
                        <select id="paymentCompany" name="company_id" class="pay-input">
                            <option value="">Select Company</option>
                            @foreach($companies as $company)
                                <option value="{{ $company->id }}" @selected((string)old('company_id') === (string)$company->id)>{{ $company->name }}</option>
                            @endforeach
                        </select>
                        <div id="companySourceText" class="mt-1 text-[10px] font-bold text-slate-500">Company will be identified from Bill/LR or Bank where possible.</div>
                    </div>
                    <div id="bankFieldWrap" class="pay-field conditional-field hidden">
                        <label for="paymentBank">Bank *</label>
                        <select id="paymentBank" name="bank_id" class="pay-input">
                            <option value="">Select Bank</option>
                            @foreach($banks as $bank)
                                <option value="{{ $bank->id }}" data-company-id="{{ $bank->company_id }}" @selected((string)old('bank_id', $defaultBankId) === (string)$bank->id)>{{ $bank->company?->name ? $bank->company->name.' · ' : '' }}{{ $bank->name }}</option>
                            @endforeach
                        </select>
                    </div>
                    <div id="chequeStatusWrap" class="pay-field conditional-field hidden">
                        <label for="chequeStatus">Cheque Status *</label>
                        <select id="chequeStatus" name="cheque_status" class="pay-input">
                            <option value="deposited" @selected(old('cheque_status','deposited') === 'deposited')>Deposited</option>
                            <option value="cleared" @selected(old('cheque_status') === 'cleared')>Cleared</option>
                        </select>
                    </div>
                    <div class="pay-field">
                        <label for="paymentReference">Reference / Txn No.</label>
                        <input id="paymentReference" name="reference" value="{{ old('reference') }}" maxlength="150" class="pay-input" autocomplete="off">
                    </div>
                    <div class="pay-field full">
                        <label for="paymentAttachment">Receipt / Attachment</label>
                        <input id="paymentAttachment" name="attachment" type="file" accept=".pdf,.jpg,.jpeg,.png,.webp" class="pay-input pay-file">
                    </div>
                    <div class="pay-field full">
                        <label for="paymentRemarks">Remarks</label>
                        <input id="paymentRemarks" name="remarks" value="{{ old('remarks') }}" maxlength="255" class="pay-input" autocomplete="off">
                    </div>
                </div>

                <div class="payment-help">Enter: {{ $paymentType === 'customer' ? 'Customer' : 'Supplier' }} → Payment Against → Bill/LR (when required) → Date → Amount{{ $paymentType === 'customer' ? ' → TDS' : '' }} → Mode → Company/Bank (auto where possible) → Cheque Status (when required) → Reference → Attachment → Remarks → Save · Esc Close · Ctrl+S Save · Receipt supports PDF/JPG/PNG/WEBP up to 10 MB.</div>

                <div class="payment-modal-actions">
                    <button type="button" id="cancelPaymentModal" class="modal-btn">Cancel</button>
                    <button type="submit" id="savePaymentBtn" class="modal-btn primary">{{ $paymentType === 'customer' ? 'Save Receipt' : 'Save Payment' }}</button>
                </div>
            </form>
        </div>
    </div>
</div>

@if($paymentType === 'customer')
<div id="customerReceiptPrintModal" class="receipt-print-backdrop hidden" role="dialog" aria-modal="true" aria-labelledby="customerReceiptPrintTitle">
    <div class="receipt-print-modal">
        <div class="receipt-print-head">
            <h2 id="customerReceiptPrintTitle">Customer Receipt Print Preview</h2>
            <div class="receipt-print-actions">
                <button type="button" id="customerReceiptPrintNow">Print</button>
                <button type="button" id="closeCustomerReceiptPrint" class="close" aria-label="Close">×</button>
            </div>
        </div>
        <iframe id="customerReceiptPrintFrame" class="receipt-print-frame" src="about:blank" title="Customer Receipt Print Preview"></iframe>
    </div>
</div>
@endif
@endsection

@push('scripts')
<script>
document.addEventListener('DOMContentLoaded', () => {
    const modal = document.getElementById('paymentModalBackdrop');
    const openBtn = document.getElementById('openPaymentModal');
    const receiptPrintModal = document.getElementById('customerReceiptPrintModal');
    const receiptPrintFrame = document.getElementById('customerReceiptPrintFrame');
    const receiptPrintNow = document.getElementById('customerReceiptPrintNow');
    const closeReceiptPrint = document.getElementById('closeCustomerReceiptPrint');
    let receiptPrintOpener = null;
    let receiptAutoPrintPending = false;
    const filterPartyInput = document.getElementById('filterParty');
    const filterPartyButton = document.getElementById('filterPartyButton');
    const filterPartyText = document.getElementById('filterPartyText');
    const filterMode = document.getElementById('filterMode');
    const filterPartyType = @json($paymentType === 'customer' ? 'customers' : 'suppliers');
    const filterPartyTitle = @json('Select '.$partyLabel);
    const filterPartyPlaceholder = @json('All '.$partyLabel);
    const closeBtn = document.getElementById('closePaymentModal');
    const cancelBtn = document.getElementById('cancelPaymentModal');
    const form = document.getElementById('paymentEntryForm');
    const partyInput = document.getElementById('partyId');
    const partyBtn = document.getElementById('partySelectorBtn');
    const partyOptionsSource = document.getElementById('partyOptionsSource');
    const partyType = partyBtn?.dataset.partyType || '';
    const partyTitle = partyBtn?.dataset.partyTitle || 'Select';
    const date = document.getElementById('paymentDate');
    const amount = document.getElementById('paymentAmount');
    const tdsFieldWrap = document.getElementById('tdsFieldWrap');
    const tdsPercent = document.getElementById('tdsPercent');
    const netReceiptWrap = document.getElementById('netReceiptWrap');
    const netReceiptAmount = document.getElementById('netReceiptAmount');
    const tdsAmountText = document.getElementById('tdsAmountText');
    const mode = document.getElementById('paymentMode');
    const company = document.getElementById('paymentCompany');
    const companySourceText = document.getElementById('companySourceText');
    const bank = document.getElementById('paymentBank');
    const bankFieldWrap = document.getElementById('bankFieldWrap');
    const chequeStatus = document.getElementById('chequeStatus');
    const chequeStatusWrap = document.getElementById('chequeStatusWrap');
    const reference = document.getElementById('paymentReference');
    const attachment = document.getElementById('paymentAttachment');
    const remarks = document.getElementById('paymentRemarks');
    const save = document.getElementById('savePaymentBtn');
    const isCustomerPayment = @json($paymentType === 'customer');
    const pendingAllocations = isCustomerPayment ? @json($pendingBills ?? []) : @json($pendingSupplierBills ?? []);
    const partyOutstandings = isCustomerPayment ? @json($customerOutstandings ?? []) : @json($supplierOutstandings ?? []);
    const partyOutstanding = document.getElementById('partyOutstanding');
    const paymentAgainst = document.getElementById('paymentAgainst');
    const billFieldWrap = document.getElementById('billFieldWrap');
    const allocationId = document.getElementById('allocationId');
    const billSummary = document.getElementById('billSummary');
    const billTotal = document.getElementById('billTotal');
    const billPaid = document.getElementById('billPaid');
    const billPending = document.getElementById('billPending');
    const oldAllocationId = isCustomerPayment ? @json((string) old('invoice_batch_id', '')) : @json((string) old('voucher_id', ''));
    let modalOpener = null;

    const setFilterParty = (id, label = '') => {
        if (!filterPartyInput || !filterPartyButton || !filterPartyText) return;
        filterPartyInput.value = id || '';
        filterPartyText.textContent = id ? (label || filterPartyTitle) : filterPartyPlaceholder;
        filterPartyButton.classList.toggle('empty', !id);
    };

    const openFilterPartySelector = (search = '') => {
        if (!filterPartyButton || !window.MasterSelector) return;
        window.MasterSelector.open({
            type: filterPartyType,
            title: filterPartyTitle,
            search,
            opener: filterPartyButton,
            allowAdd: false,
            onSelect: item => {
                setFilterParty(item.id, item.label || item.name);
                setTimeout(() => filterMode?.focus(), 20);
            },
        });
    };

    const focusParty = () => partyBtn?.focus();
    const money = value => '₹' + Number(value || 0).toLocaleString('en-IN', {minimumFractionDigits:2, maximumFractionDigits:2});
    const partyKey = isCustomerPayment ? 'customer_id' : 'supplier_id';
    const bankModes = ['neft','rtgs','upi','bank','bank transfer'];
    const modeKey = () => String(mode?.value || '').trim().toLowerCase();
    const needsBankForMode = () => bankModes.includes(modeKey()) || modeKey() === 'cheque';
    const selectedBankCompanyId = () => String(bank?.selectedOptions?.[0]?.dataset?.companyId || '');
    const selectedAllocationCompanyId = () => String(selectedBill()?.company_id || '');

    const setCompanyMode = (companyId = '', source = 'manual') => {
        if (!company) return;

        const auto = source !== 'manual';
        company.disabled = auto;
        company.required = !auto;

        if (companyId) company.value = String(companyId);
        else if (auto) company.value = '';

        if (companySourceText) {
            companySourceText.textContent =
                source === 'bill' ? 'Auto selected from selected Bill / LR.'
                : source === 'bank' ? 'Auto selected from selected Company Bank.'
                : 'Select Company manually for this On Account cash/non-bank payment.';
        }
    };

    const filterBankOptions = companyId => {
        if (!bank) return;
        const wanted = String(companyId || '');
        let selectedStillAllowed = !bank.value;

        Array.from(bank.options).forEach(option => {
            if (!option.value) {
                option.hidden = false;
                return;
            }

            const allowed = !wanted || String(option.dataset.companyId || '') === wanted;
            option.hidden = !allowed;
            if (allowed && option.value === bank.value) selectedStillAllowed = true;
        });

        if (!selectedStillAllowed) bank.value = '';
    };

    const refreshCompanyAndBank = () => {
        if (!company) return;

        const againstBill = paymentAgainst?.value === 'against_bill';
        const allocationCompanyId = againstBill ? selectedAllocationCompanyId() : '';
        const needsBank = needsBankForMode();

        if (againstBill && allocationCompanyId) {
            setCompanyMode(allocationCompanyId, 'bill');
            filterBankOptions(allocationCompanyId);
            return;
        }

        if (needsBank) {
            filterBankOptions('');
            const bankCompanyId = selectedBankCompanyId();
            setCompanyMode(bankCompanyId, 'bank');
            return;
        }

        filterBankOptions('');
        setCompanyMode(company.value || @json((string)old('company_id', '')), 'manual');
    };

    const refreshModeFields = () => {
        const key = modeKey();
        const needsBank = needsBankForMode();
        const cheque = key === 'cheque';
        bankFieldWrap?.classList.toggle('hidden', !needsBank);
        chequeStatusWrap?.classList.toggle('hidden', !cheque);
        if (bank) bank.required = needsBank;
        if (chequeStatus) chequeStatus.required = cheque;
        if (!needsBank && bank) bank.value = '';
        if (!cheque && chequeStatus) chequeStatus.value = 'deposited';
        refreshCompanyAndBank();
    };

    const refreshTds = () => {
        if (!isCustomerPayment || !tdsFieldWrap || !netReceiptWrap) return;

        // TDS applies to both On Account and Against Bill receipts.
        tdsFieldWrap.classList.remove('hidden');
        netReceiptWrap.classList.remove('hidden');

        const gross = Math.max(0, Number(amount?.value || 0));
        const pct = Math.min(100, Math.max(0, Number(tdsPercent?.value || 0)));
        const tds = Math.round((gross * pct / 100) * 100) / 100;
        const net = Math.max(0, Math.round((gross - tds) * 100) / 100);

        if (tdsAmountText) tdsAmountText.textContent = money(tds);
        if (netReceiptAmount) netReceiptAmount.value = money(net);
    };

    const selectedBill = () => pendingAllocations.find(item => String(item.id) === String(allocationId?.value || ''));

    const updateBillSummary = () => {
        if (!billSummary) return;
        const bill = selectedBill();
        if (!bill) {
            billSummary.classList.add('hidden');
            amount?.removeAttribute('max');
            if (amount) amount.placeholder = '0.00';
            return;
        }
        billSummary.classList.remove('hidden');
        billTotal.textContent = money(bill.total_amount);
        billPaid.textContent = money(bill.paid_amount);
        billPending.textContent = money(bill.pending_amount);
        amount.max = Number(bill.pending_amount).toFixed(2);
        amount.placeholder = 'Max ' + money(bill.pending_amount);
        refreshCompanyAndBank();
    };

    const refreshBillOptions = (preferredId = '') => {
        if (!allocationId) return;
        const selectedParty = String(partyInput?.value || '');
        const options = pendingAllocations.filter(item => String(item[partyKey]) === selectedParty);
        allocationId.replaceChildren();
        const placeholder = document.createElement('option');
        placeholder.value = '';
        placeholder.textContent = options.length
            ? (isCustomerPayment ? 'Select Pending Bill' : 'Select Pending Supplier Bill / LR')
            : (isCustomerPayment ? 'No pending bills for this customer' : 'No pending bills / LR for this supplier');
        allocationId.appendChild(placeholder);
        options.forEach(item => {
            const option = document.createElement('option');
            option.value = String(item.id);
            option.textContent = `${item.bill_no} | ${item.invoice_date || '-'} | Pending ${money(item.pending_amount)}`;
            allocationId.appendChild(option);
        });
        const wanted = String(preferredId || '');
        if (wanted && options.some(item => String(item.id) === wanted)) allocationId.value = wanted;
        updateBillSummary();
        refreshCompanyAndBank();
    };

    const refreshPaymentAgainst = (preferredId = '') => {
        if (!paymentAgainst || !billFieldWrap || !allocationId) return;
        const againstBill = paymentAgainst.value === 'against_bill';
        billFieldWrap.classList.toggle('hidden', !againstBill);
        allocationId.required = againstBill;
        if (againstBill) {
            refreshBillOptions(preferredId || allocationId.value);
        } else {
            allocationId.value = '';
            billSummary?.classList.add('hidden');
            amount?.removeAttribute('max');
            if (amount) amount.placeholder = '0.00';
        }
        refreshTds();
        refreshCompanyAndBank();
    };

    const updatePartyOutstanding = id => {
        if (!partyOutstanding) return;
        const hasParty = !!id;
        const value = hasParty ? Number(partyOutstandings[String(id)] || 0) : 0;
        partyOutstanding.classList.toggle('empty', !hasParty);
        const amountNode = partyOutstanding.querySelector('b');
        if (amountNode) amountNode.textContent = hasParty ? money(value) : '—';
    };

    const setParty = (id, label) => {
        partyInput.value = id || '';
        partyBtn.textContent = label || partyTitle;
        partyBtn.classList.toggle('empty', !id);
        if (partyOptionsSource) partyOptionsSource.value = id || '';
        updatePartyOutstanding(id);
        refreshPaymentAgainst();
    };

    const syncInitialParty = () => {
        const id = partyInput?.value || '';
        if (!id || !partyOptionsSource) {
            setParty('', '');
            return;
        }
        const option = Array.from(partyOptionsSource.options).find(item => String(item.value) === String(id));
        setParty(id, option?.textContent?.trim() || partyTitle);
    };

    const openPartySelector = (search = '') => {
        window.MasterSelector.open({
            type: partyType,
            title: partyTitle,
            search,
            opener: partyBtn,
            allowAdd: false,
            onSelect: item => {
                setParty(item.id, item.label || item.name);
                setTimeout(() => paymentAgainst?.focus(), 20);
            },
        });
    };

    const openModal = (opener = openBtn) => {
        modalOpener = opener;
        modal.classList.remove('hidden');
        document.body.style.overflow = 'hidden';
        setTimeout(focusParty, 30);
    };

    const closeModal = () => {
        modal.classList.add('hidden');
        document.body.style.overflow = '';
        setTimeout(() => modalOpener?.focus?.(), 0);
    };

    syncInitialParty();
    refreshPaymentAgainst(oldAllocationId);
    refreshTds();
    refreshModeFields();

    paymentAgainst?.addEventListener('change', () => {
        refreshPaymentAgainst();
        setTimeout(() => paymentAgainst.value === 'against_bill' ? allocationId?.focus() : date?.focus(), 0);
    });
    allocationId?.addEventListener('change', () => { updateBillSummary(); refreshCompanyAndBank(); });
    amount?.addEventListener('input', refreshTds);
    tdsPercent?.addEventListener('input', refreshTds);
    tdsPercent?.addEventListener('change', refreshTds);
    mode?.addEventListener('change',()=>{refreshModeFields();setTimeout(()=>{if(needsBankForMode())bank?.focus();else if(company && !company.disabled)company.focus();else reference?.focus();},0);});
    bank?.addEventListener('change', refreshCompanyAndBank);

    filterPartyButton?.addEventListener('click', () => openFilterPartySelector());
    filterPartyButton?.addEventListener('keydown', event => {
        if (event.key === 'Backspace' || event.key === 'Delete') {
            event.preventDefault();
            setFilterParty('', '');
            return;
        }

        if (event.key === 'Enter') {
            event.preventDefault();
            if (filterPartyInput?.value) filterMode?.focus();
            else openFilterPartySelector();
            return;
        }

        if (event.key === ' ' && !filterPartyInput?.value) {
            event.preventDefault();
            openFilterPartySelector();
            return;
        }

        if (event.key.length === 1 && !event.ctrlKey && !event.altKey && !event.metaKey) {
            event.preventDefault();
            openFilterPartySelector(event.key);
        }
    });

    const openReceiptPrint = button => {
        if (!receiptPrintModal || !receiptPrintFrame) return;
        receiptPrintOpener = button;
        receiptAutoPrintPending = true;
        receiptPrintModal.classList.remove('hidden');
        document.body.style.overflow = 'hidden';
        receiptPrintFrame.src = button.dataset.printUrl || 'about:blank';
    };
    const closeReceiptPrintModal = () => {
        if (!receiptPrintModal || !receiptPrintFrame) return;
        receiptAutoPrintPending = false;
        receiptPrintModal.classList.add('hidden');
        receiptPrintFrame.src = 'about:blank';
        document.body.style.overflow = '';
        setTimeout(() => receiptPrintOpener?.focus?.(), 20);
    };
    document.querySelectorAll('[data-customer-receipt-print]').forEach(button => button.addEventListener('click', () => openReceiptPrint(button)));

    receiptPrintFrame?.addEventListener('load', () => {
        if (!receiptAutoPrintPending || receiptPrintFrame.src === 'about:blank') return;

        receiptAutoPrintPending = false;

        // Let the receipt finish painting inside the iframe, then open
        // the browser print dialog automatically.
        setTimeout(() => {
            try {
                receiptPrintFrame.contentWindow?.focus();
                receiptPrintFrame.contentWindow?.print();
            } catch (error) {}
        }, 150);
    });

    closeReceiptPrint?.addEventListener('click', closeReceiptPrintModal);
    receiptPrintModal?.addEventListener('mousedown', event => { if (event.target === receiptPrintModal) closeReceiptPrintModal(); });
    receiptPrintNow?.addEventListener('click', () => {
        try { receiptPrintFrame?.contentWindow?.focus(); receiptPrintFrame?.contentWindow?.print(); } catch (error) {}
    });

    openBtn?.addEventListener('click', () => openModal(openBtn));
    closeBtn?.addEventListener('click', closeModal);
    cancelBtn?.addEventListener('click', closeModal);
    modal?.addEventListener('mousedown', event => {
        if (event.target === modal) closeModal();
    });

    partyBtn?.addEventListener('click', () => openPartySelector());
    partyBtn?.addEventListener('keydown', event => {
        if (event.key === 'Backspace') {
            event.preventDefault();
            setParty('', '');
            return;
        }
        if (event.key === 'Enter') {
            event.preventDefault();
            if (partyInput.value) paymentAgainst?.focus();
            else openPartySelector();
            return;
        }
        if (event.key.length === 1 && !event.ctrlKey && !event.altKey && !event.metaKey) {
            event.preventDefault();
            openPartySelector(event.key);
        }
    });

    const navigationFields = [paymentAgainst, allocationId, date, amount, tdsPercent, mode, company, bank, chequeStatus, reference, attachment, remarks, save].filter(Boolean);
    const visibleOrder = () => navigationFields.filter(el => el.offsetParent !== null && !el.disabled);
    navigationFields.forEach(el => el.addEventListener('keydown', event => {
        if (event.key === 'Backspace' && el instanceof HTMLInputElement && el.type === 'date') {
            event.preventDefault();
            el.value = '';
            return;
        }
        if (event.key !== 'Enter') return;
        if (el === attachment) return;
        event.preventDefault();
        if (el === date && !date.value) {
            date.showPicker?.();
            return;
        }
        const order = visibleOrder();
        const index = order.indexOf(el);
        if (index >= 0 && index < order.length - 1) {
            order[index + 1]?.focus();
            if (order[index + 1] instanceof HTMLInputElement && ['text','number'].includes(order[index + 1].type)) order[index + 1].select?.();
        } else {
            form.requestSubmit();
        }
    }));

    window.addEventListener('keydown', event => {
        if (receiptPrintModal && !receiptPrintModal.classList.contains('hidden')) {
            if (event.key === 'Escape') {
                event.preventDefault();
                event.stopImmediatePropagation();
                closeReceiptPrintModal();
            }
            return;
        }
        if (!modal.classList.contains('hidden')) {
            if (event.key === 'Escape') {
                event.preventDefault();
                event.stopImmediatePropagation();
                closeModal();
                return;
            }
            if ((event.ctrlKey || event.metaKey) && event.key.toLowerCase() === 's') {
                event.preventDefault();
                form.requestSubmit();
            }
            return;
        }
        if ((event.ctrlKey || event.metaKey) && event.key.toLowerCase() === 's') {
            event.preventDefault();
            openModal(openBtn);
        }
    });

    document.querySelectorAll('[data-delete-payment-form]').forEach(deleteForm => {
        deleteForm.addEventListener('submit', event => {
            if (!confirm('Delete this payment entry?')) event.preventDefault();
        });
    });

    document.getElementById('closePaymentWorkspace')?.addEventListener('click', () => window.AppPageExit?.('#nav-payments'));

    @if($errors->any())
        openModal(openBtn);
    @endif
});
</script>
@endpush
