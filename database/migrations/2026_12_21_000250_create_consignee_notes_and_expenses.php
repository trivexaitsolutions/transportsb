<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        if (! Schema::hasTable('consignee_notes')) {
            Schema::create('consignee_notes', function (Blueprint $table) {
                $table->id();
                $table->string('lr_no', 100)->unique();
                $table->date('note_date')->index();
                $table->string('branch', 180)->nullable();
                $table->string('consignor', 255)->nullable();
                $table->string('consignee', 255)->nullable();
                $table->string('from_location', 180)->nullable();
                $table->string('to_location', 180)->nullable();
                $table->string('packages', 80)->nullable();
                $table->text('said_to_contain')->nullable();
                $table->string('weight', 80)->nullable();
                $table->decimal('rate', 15, 2)->nullable();
                $table->decimal('freight', 15, 2)->default(0);
                $table->decimal('lt_charge', 15, 2)->default(0);
                $table->decimal('hamali', 15, 2)->default(0);
                $table->decimal('statistical_charges', 15, 2)->default(0);
                $table->decimal('risk_charges', 15, 2)->default(0);
                $table->decimal('other_charges', 15, 2)->default(0);
                $table->decimal('total', 15, 2)->default(0);
                $table->enum('payment_status', ['to_pay', 'to_be_billed', 'paid'])->default('to_be_billed');
                $table->string('chassis_no', 120)->nullable();
                $table->string('truck_no', 120)->nullable();
                $table->string('declared_value', 120)->nullable();
                $table->string('invoice_no', 120)->nullable();
                $table->string('insurance', 255)->nullable();
                $table->foreignId('created_by')->nullable()->constrained('users')->nullOnDelete();
                $table->timestamps();
            });
        }

        if (! Schema::hasTable('expense_types')) {
            Schema::create('expense_types', function (Blueprint $table) {
                $table->id();
                $table->string('name', 150)->unique();
                $table->timestamps();
            });
        }

        if (! Schema::hasTable('expenses')) {
            Schema::create('expenses', function (Blueprint $table) {
                $table->id();
                $table->date('expense_date')->index();
                $table->foreignId('expense_type_id')->constrained('expense_types')->restrictOnDelete();
                $table->decimal('amount', 15, 2);
                $table->enum('payment_method', ['cash', 'bank']);
                $table->foreignId('bank_id')->nullable()->constrained('banks')->restrictOnDelete();
                $table->text('note')->nullable();
                $table->foreignId('created_by')->nullable()->constrained('users')->nullOnDelete();
                $table->timestamps();
                $table->index(['expense_date', 'expense_type_id']);
            });
        }
    }

    public function down(): void
    {
        Schema::dropIfExists('expenses');
        Schema::dropIfExists('expense_types');
        Schema::dropIfExists('consignee_notes');
    }
};
