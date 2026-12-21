<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;

class InvoiceBatch extends Model
{
    protected $fillable = [
        'company_id', 'bill_no', 'invoice_date', 'customer_id', 'sales_order_id', 'tax_mode', 'trip_count', 'billing_type', 'total_ton', 'rate_per_ton', 'customer_freight',
        'gst_rate', 'gst_amount', 'rcm_rate', 'rcm_amount', 'other_charges', 'total_amount', 'remarks', 'created_by',
    ];

    protected function casts(): array
    {
        return [
            'invoice_date' => 'date',
            'trip_count' => 'integer',
            'billing_type' => 'string',
            'total_ton' => 'decimal:3',
            'rate_per_ton' => 'decimal:2',
            'customer_freight' => 'decimal:2',
            'tax_mode' => 'string',
            'gst_rate' => 'decimal:2',
            'gst_amount' => 'decimal:2',
            'rcm_rate' => 'decimal:2',
            'rcm_amount' => 'decimal:2',
            'other_charges' => 'decimal:2',
            'total_amount' => 'decimal:2',
        ];
    }

    public function company(): BelongsTo { return $this->belongsTo(Company::class); }
    public function customer(): BelongsTo { return $this->belongsTo(Customer::class); }
    public function salesOrder(): BelongsTo { return $this->belongsTo(SalesOrder::class); }
    public function items(): HasMany { return $this->hasMany(InvoiceItem::class); }
    public function attachments(): HasMany { return $this->hasMany(InvoiceAttachment::class); }
    public function payments(): HasMany { return $this->hasMany(CustomerPayment::class); }
}
