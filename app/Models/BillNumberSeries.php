<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class BillNumberSeries extends Model
{
    protected $table = 'bill_number_series';

    protected $fillable = [
        'company_id',
        'prefix',
        'start_number',
        'next_number',
        'number_digits',
        'suffix',
        'is_active',
    ];

    protected function casts(): array
    {
        return [
            'company_id' => 'integer',
            'start_number' => 'integer',
            'next_number' => 'integer',
            'number_digits' => 'integer',
            'is_active' => 'boolean',
        ];
    }

    public function company(): BelongsTo
    {
        return $this->belongsTo(Company::class);
    }

    public function formatNumber(?int $number = null): string
    {
        $number ??= (int) $this->next_number;
        $padded = str_pad((string) $number, max(1, (int) $this->number_digits), '0', STR_PAD_LEFT);

        return (string) $this->prefix.$padded.(string) ($this->suffix ?? '');
    }
}
