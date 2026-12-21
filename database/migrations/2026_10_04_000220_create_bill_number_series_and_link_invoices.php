<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

return new class extends Migration {
    public function up(): void
    {
        Schema::create('bill_number_series', function (Blueprint $table) {
            $table->id();
            $table->foreignId('company_id')->unique()->constrained('companies')->restrictOnDelete();
            $table->string('prefix', 100)->default('');
            $table->unsignedBigInteger('start_number')->default(1);
            $table->unsignedBigInteger('next_number')->default(1);
            $table->unsignedTinyInteger('number_digits')->default(6);
            $table->string('suffix', 100)->nullable();
            $table->boolean('is_active')->default(true);
            $table->timestamps();
        });

        if (! Schema::hasColumn('invoice_batches', 'company_id')) {
            Schema::table('invoice_batches', function (Blueprint $table) {
                $table->unsignedBigInteger('company_id')->nullable()->after('id');
                $table->index(['company_id', 'invoice_date'], 'invoice_batches_company_date_index');
            });
        }

        $invoiceIds = DB::table('invoice_batches')->whereNull('company_id')->orderBy('id')->pluck('id');
        foreach ($invoiceIds as $invoiceId) {
            $companyId = DB::table('invoice_items')
                ->join('vouchers', 'vouchers.id', '=', 'invoice_items.voucher_id')
                ->where('invoice_items.invoice_batch_id', $invoiceId)
                ->whereNotNull('vouchers.company_id')
                ->orderBy('invoice_items.id')
                ->value('vouchers.company_id');

            if ($companyId) {
                DB::table('invoice_batches')->where('id', $invoiceId)->update(['company_id' => $companyId]);
            }
        }

        if ($this->indexExists('invoice_batches', 'invoice_batches_bill_no_unique')) {
            DB::statement('ALTER TABLE `invoice_batches` DROP INDEX `invoice_batches_bill_no_unique`');
        }

        if (! $this->indexExists('invoice_batches', 'invoice_batches_company_bill_no_unique')) {
            Schema::table('invoice_batches', function (Blueprint $table) {
                $table->unique(['company_id', 'bill_no'], 'invoice_batches_company_bill_no_unique');
            });
        }

        if (! $this->foreignKeyExists('invoice_batches', 'invoice_batches_company_id_foreign')) {
            Schema::table('invoice_batches', function (Blueprint $table) {
                $table->foreign('company_id', 'invoice_batches_company_id_foreign')
                    ->references('id')
                    ->on('companies')
                    ->restrictOnDelete();
            });
        }

        foreach (DB::table('companies')->orderBy('id')->get(['id']) as $company) {
            $numbers = DB::table('invoice_batches')
                ->where('company_id', $company->id)
                ->pluck('bill_no')
                ->map(function ($billNo) {
                    return preg_match('/^BILL-(\d+)$/', (string) $billNo, $matches)
                        ? (int) $matches[1]
                        : null;
                })
                ->filter(fn ($number) => $number !== null)
                ->values();

            $startNumber = $numbers->isNotEmpty() ? max(1, (int) $numbers->min()) : 1;
            $nextNumber = $numbers->isNotEmpty() ? ((int) $numbers->max() + 1) : 1;

            DB::table('bill_number_series')->insert([
                'company_id' => $company->id,
                'prefix' => 'BILL-',
                'start_number' => $startNumber,
                'next_number' => $nextNumber,
                'number_digits' => 6,
                'suffix' => null,
                'is_active' => true,
                'created_at' => now(),
                'updated_at' => now(),
            ]);
        }
    }

    public function down(): void
    {
        if ($this->foreignKeyExists('invoice_batches', 'invoice_batches_company_id_foreign')) {
            DB::statement('ALTER TABLE `invoice_batches` DROP FOREIGN KEY `invoice_batches_company_id_foreign`');
        }

        if ($this->indexExists('invoice_batches', 'invoice_batches_company_bill_no_unique')) {
            DB::statement('ALTER TABLE `invoice_batches` DROP INDEX `invoice_batches_company_bill_no_unique`');
        }

        if ($this->indexExists('invoice_batches', 'invoice_batches_company_date_index')) {
            DB::statement('ALTER TABLE `invoice_batches` DROP INDEX `invoice_batches_company_date_index`');
        }

        if (Schema::hasColumn('invoice_batches', 'company_id')) {
            Schema::table('invoice_batches', function (Blueprint $table) {
                $table->dropColumn('company_id');
            });
        }

        if (! $this->indexExists('invoice_batches', 'invoice_batches_bill_no_unique')) {
            Schema::table('invoice_batches', function (Blueprint $table) {
                $table->unique('bill_no', 'invoice_batches_bill_no_unique');
            });
        }

        Schema::dropIfExists('bill_number_series');
    }

    private function indexExists(string $table, string $index): bool
    {
        return DB::table('information_schema.STATISTICS')
            ->whereRaw('TABLE_SCHEMA = DATABASE()')
            ->where('TABLE_NAME', $table)
            ->where('INDEX_NAME', $index)
            ->exists();
    }

    private function foreignKeyExists(string $table, string $foreignKey): bool
    {
        return DB::table('information_schema.TABLE_CONSTRAINTS')
            ->whereRaw('CONSTRAINT_SCHEMA = DATABASE()')
            ->where('TABLE_NAME', $table)
            ->where('CONSTRAINT_NAME', $foreignKey)
            ->where('CONSTRAINT_TYPE', 'FOREIGN KEY')
            ->exists();
    }
};
