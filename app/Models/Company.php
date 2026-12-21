<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\HasMany;
use Illuminate\Database\Eloquent\Relations\HasOne;

class Company extends Model
{
    protected $fillable = [
        'name',
        'gst_no',
        'address',
    ];

    public function banks(): HasMany
    {
        return $this->hasMany(Bank::class);
    }

    public function vouchers(): HasMany
    {
        return $this->hasMany(Voucher::class);
    }

    public function billNumberSeries(): HasOne
    {
        return $this->hasOne(BillNumberSeries::class);
    }

    public function invoices(): HasMany
    {
        return $this->hasMany(InvoiceBatch::class);
    }
}
