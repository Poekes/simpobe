<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\File;
use Illuminate\Support\Facades\Schema;

class SimpobeSqlSeeder extends Seeder
{
    /**
     * Seed the full S1 Informatika curriculum dataset from simpobe.sql when running on MySQL/MariaDB.
     */
    public function run(): void
    {
        if (! in_array(DB::getDriverName(), ['mysql', 'mariadb'], true)) {
            return;
        }

        if (Schema::hasTable('mata_kuliah') && DB::table('mata_kuliah')->count() > 1) {
            return;
        }

        $sqlPath = base_path('simpobe.sql');

        if (! File::exists($sqlPath)) {
            return;
        }

        $statements = self::extractSqlStatements(File::get($sqlPath));

        if ($statements === []) {
            return;
        }

        Schema::disableForeignKeyConstraints();

        try {
            Schema::dropAllTables();

            foreach ($statements as $statement) {
                $upper = strtoupper(ltrim($statement));

                if ($upper === 'START TRANSACTION' || $upper === 'COMMIT') {
                    continue;
                }

                DB::unprepared($statement);
            }
        } finally {
            Schema::enableForeignKeyConstraints();
        }
    }

    /**
     * Split a SQL dump into individual executable statements while respecting quotes and comments.
     *
     * @return array<int, string>
     */
    public static function extractSqlStatements(string $sql): array
    {
        $statements = [];
        $buffer = '';
        $length = strlen($sql);
        $activeQuote = null;
        $inLineComment = false;
        $inBlockComment = false;

        for ($i = 0; $i < $length; $i++) {
            $char = $sql[$i];
            $next = $i + 1 < $length ? $sql[$i + 1] : '';

            if ($inLineComment) {
                if ($char === "\n") {
                    $inLineComment = false;
                }

                continue;
            }

            if ($inBlockComment) {
                if ($char === '*' && $next === '/') {
                    $inBlockComment = false;
                    $i++;
                }

                continue;
            }

            if ($activeQuote !== null) {
                $buffer .= $char;

                if ($activeQuote !== '`' && $char === '\\' && $i + 1 < $length) {
                    $buffer .= $sql[$i + 1];
                    $i++;

                    continue;
                }

                if ($char === $activeQuote) {
                    if ($activeQuote !== '`' && $next === $activeQuote) {
                        $buffer .= $next;
                        $i++;
                    } else {
                        $activeQuote = null;
                    }
                }

                continue;
            }

            if ($char === '-' && $next === '-') {
                $third = $i + 2 < $length ? $sql[$i + 2] : '';

                if ($third === ' ' || $third === "\t" || $third === "\r" || $third === "\n" || $third === '') {
                    $inLineComment = true;
                    $i++;

                    continue;
                }
            }

            if ($char === '#') {
                $inLineComment = true;

                continue;
            }

            if ($char === '/' && $next === '*') {
                $third = $i + 2 < $length ? $sql[$i + 2] : '';

                if ($third !== '!') {
                    $inBlockComment = true;
                    $i++;

                    continue;
                }
            }

            if ($char === "'" || $char === '"' || $char === '`') {
                $activeQuote = $char;
                $buffer .= $char;

                continue;
            }

            if ($char === ';') {
                $trimmed = trim($buffer);

                if ($trimmed !== '') {
                    $statements[] = $trimmed;
                }

                $buffer = '';

                continue;
            }

            $buffer .= $char;
        }

        $trimmed = trim($buffer);

        if ($trimmed !== '') {
            $statements[] = $trimmed;
        }

        return $statements;
    }
}
