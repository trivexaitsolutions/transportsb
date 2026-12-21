<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class ConsigneeNote extends Model
{
    protected $fillable = [
        'lr_no', 'note_date', 'branch', 'consignor', 'consignee', 'from_location', 'to_location',
        'packages', 'said_to_contain', 'weight', 'rate', 'freight', 'lt_charge', 'hamali',
        'statistical_charges', 'risk_charges', 'other_charges', 'total', 'payment_status',
        'chassis_no', 'truck_no', 'declared_value', 'invoice_no', 'insurance', 'created_by',
    ];

    protected function casts(): array
    {
        return ['note_date' => 'date'];
    }
}
