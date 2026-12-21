<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        if (! Schema::hasColumn('customer_party_payments', 'company_id')) {
            Schema::table('customer_party_payments', function (Blueprint $table) {
                $table->foreignId('company_id')
                    ->nullable()
                    ->after('customer_id')
                    ->constrained('companies')
                    ->restrictOnDelete();
            });
        }

        if (! Schema::hasColumn('supplier_party_payments', 'company_id')) {
            Schema::table('supplier_party_payments', function (Blueprint $table) {
                $table->foreignId('company_id')
                    ->nullable()
                    ->after('supplier_id')
                    ->constrained('companies')
                    ->restrictOnDelete();
            });
        }

        // Backfill historical payments where Company can be derived safely.
        DB::statement("
            UPDATE customer_party_payments cpp
            LEFT JOIN invoice_batches ib ON ib.id = cpp.invoice_batch_id
            LEFT JOIN banks b ON b.id = cpp.bank_id
            SET cpp.company_id = COALESCE(ib.company_id, b.company_id)
            WHERE cpp.company_id IS NULL
        ");

        DB::statement("
            UPDATE supplier_party_payments spp
            LEFT JOIN vouchers v ON v.id = spp.voucher_id
            LEFT JOIN banks b ON b.id = spp.bank_id
            SET spp.company_id = COALESCE(v.company_id, b.company_id)
            WHERE spp.company_id IS NULL
        ");
    }

    public function down(): void
    {
        if (Schema::hasColumn('customer_party_payments', 'company_id')) {
            Schema::table('customer_party_payments', function (Blueprint $table) {
                $table->dropConstrainedForeignId('company_id');
            });
        }

        if (Schema::hasColumn('supplier_party_payments', 'company_id')) {
            Schema::table('supplier_party_payments', function (Blueprint $table) {
                $table->dropConstrainedForeignId('company_id');
            });
        }
    }
};
