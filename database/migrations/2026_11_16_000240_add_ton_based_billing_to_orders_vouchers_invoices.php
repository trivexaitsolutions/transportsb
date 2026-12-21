<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        // Production schema can already contain these columns from a manual SQL patch.
        // Check each column independently so partially patched databases also migrate.
        $columns = [
            'sales_orders' => [
                'billing_type' => fn (Blueprint $table) => $table->string('billing_type', 10)->default('trip')->after('per_trip_cost'),
                'total_ton' => fn (Blueprint $table) => $table->decimal('total_ton', 12, 3)->nullable()->after('billing_type'),
                'rate_per_ton' => fn (Blueprint $table) => $table->decimal('rate_per_ton', 15, 2)->nullable()->after('total_ton'),
            ],
            'vouchers' => [
                'actual_ton' => fn (Blueprint $table) => $table->decimal('actual_ton', 12, 3)->nullable()->after('lorry_number'),
            ],
            'invoice_batches' => [
                'billing_type' => fn (Blueprint $table) => $table->string('billing_type', 10)->default('trip')->after('trip_count'),
                'total_ton' => fn (Blueprint $table) => $table->decimal('total_ton', 12, 3)->nullable()->after('billing_type'),
                'rate_per_ton' => fn (Blueprint $table) => $table->decimal('rate_per_ton', 15, 2)->nullable()->after('total_ton'),
            ],
            'invoice_items' => [
                'quantity_ton' => fn (Blueprint $table) => $table->decimal('quantity_ton', 12, 3)->nullable()->after('voucher_id'),
            ],
        ];
        foreach ($columns as $table => $definitions) {
            foreach ($definitions as $column => $callback) {
                if (! Schema::hasColumn($table, $column)) {
                    Schema::table($table, $callback);
                }
            }
        }
    }

    public function down(): void
    {
        foreach ([
            'invoice_items' => ['quantity_ton'],
            'invoice_batches' => ['rate_per_ton', 'total_ton', 'billing_type'],
            'vouchers' => ['actual_ton'],
            'sales_orders' => ['rate_per_ton', 'total_ton', 'billing_type'],
        ] as $table => $columns) {
            foreach ($columns as $column) {
                if (Schema::hasColumn($table, $column)) {
                    Schema::table($table, fn (Blueprint $schema) => $schema->dropColumn($column));
                }
            }
        }
    }
};
