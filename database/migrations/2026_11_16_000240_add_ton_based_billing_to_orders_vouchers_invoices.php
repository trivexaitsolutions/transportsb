<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('sales_orders', function (Blueprint $table) {
            $table->string('billing_type', 10)->default('trip')->after('per_trip_cost');
            $table->decimal('total_ton', 12, 3)->nullable()->after('billing_type');
            $table->decimal('rate_per_ton', 15, 2)->nullable()->after('total_ton');
        });
        Schema::table('vouchers', function (Blueprint $table) {
            $table->decimal('actual_ton', 12, 3)->nullable()->after('lorry_number');
        });
        Schema::table('invoice_batches', function (Blueprint $table) {
            $table->string('billing_type', 10)->default('trip')->after('trip_count');
            $table->decimal('total_ton', 12, 3)->nullable()->after('billing_type');
            $table->decimal('rate_per_ton', 15, 2)->nullable()->after('total_ton');
        });
        Schema::table('invoice_items', function (Blueprint $table) {
            $table->decimal('quantity_ton', 12, 3)->nullable()->after('voucher_id');
        });
    }

    public function down(): void
    {
        Schema::table('invoice_items', fn (Blueprint $table) => $table->dropColumn('quantity_ton'));
        Schema::table('invoice_batches', fn (Blueprint $table) => $table->dropColumn(['billing_type', 'total_ton', 'rate_per_ton']));
        Schema::table('vouchers', fn (Blueprint $table) => $table->dropColumn('actual_ton'));
        Schema::table('sales_orders', fn (Blueprint $table) => $table->dropColumn(['billing_type', 'total_ton', 'rate_per_ton']));
    }
};
