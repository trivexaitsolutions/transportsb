<?php

namespace App\Support;

/**
 * Small dependency-free A4-landscape PDF writer for the Monthly Bill Register.
 * Uses built-in PDF Helvetica fonts (text is converted to Windows-1252).
 */
final class BillRegisterPdf
{
    private const PAGE_WIDTH = 841.89;
    private const PAGE_HEIGHT = 595.28;
    private const LEFT = 30.0;
    private const RIGHT = 30.0;
    private const BOTTOM_LIMIT = 548.0;

    private array $pages = [];
    private int $currentPage = -1;
    private float $cursor = 76.0;
    private array $columns = [64, 177, 100, 76, 108, 65, 66, 126];
    private string $dateRange = '';
    private string $scope = '';

    public function render(array $data): string
    {
        $this->dateRange = date('d-m-Y', strtotime($data['fromDate'])).' to '.date('d-m-Y', strtotime($data['toDate']));
        $this->scope = $data['selectedCompanyId'] ? 'Selected Company' : 'All Companies';
        $this->newPage();

        $groupCount = count($data['groups']);
        foreach ($data['groups'] as $groupIndex => $group) {
            $name = (string) $group['name'];
            $lastGroup = $groupIndex === $groupCount - 1;
            $this->ensureSpace($lastGroup && count($group['rows']) === 0 ? 250 : 70);
            $this->groupHeading($name, (int) $group['totals']['count']);
            $this->columnHeadings();

            if (count($group['rows']) === 0) {
                $this->drawRow(['', 'No bills for this company in the selected period.', '', '', '', '', '', ''], true);
            }
            foreach ($group['rows'] as $row) {
                $cells = $this->rowCells($row);
                $height = $this->rowHeight($cells, false);
                if ($this->cursor + $height > self::BOTTOM_LIMIT) {
                    $this->newPage();
                    $this->groupHeading($name.' (continued)', (int) $group['totals']['count']);
                    $this->columnHeadings();
                }
                $this->drawRow($cells);
            }
            $totalCells = [
                '',
                'COMPANY TOTAL - '.$group['totals']['count'].' Bill(s)',
                '',
                $this->money($group['totals']['amount']),
                'CGST '.$this->money($group['totals']['cgst'])."\n".'SGST '.$this->money($group['totals']['sgst']),
                $this->money($group['totals']['igst']),
                $this->money($group['totals']['rcm_amount']),
                '',
            ];
            $height = $this->rowHeight($totalCells, true);
            if ($this->cursor + $height + ($lastGroup ? 90 : 0) > self::BOTTOM_LIMIT) {
                $this->newPage();
                $this->groupHeading($name.' (continued)', (int) $group['totals']['count']);
                $this->columnHeadings();
            }
            $this->drawRow($totalCells, true);
            $this->cursor += 13;
        }

        $this->ensureSpace(88);
        $g = $data['grandTotals'];
        $this->text('GRAND TOTALS', self::LEFT + 3, $this->cursor, 11, true);
        $this->cursor += 19;
        $this->text('Bills: '.$g['count'].'    Freight: Rs. '.$this->money($g['amount'])
            .'    Invoice Total: Rs. '.$this->money($g['invoice_total']), self::LEFT + 3, $this->cursor, 9, true);
        $this->cursor += 16;
        $this->text('CGST: '.$this->money($g['cgst']).'    SGST: '.$this->money($g['sgst'])
            .'    IGST: '.$this->money($g['igst'])
            .'    RCM: '.$this->money($g['rcm_amount']), self::LEFT + 3, $this->cursor, 8.5);
        $this->cursor += 17;
        $this->text('Missing GSTIN: report defaults to CGST/SGST 50:50 (not a legal tax-head determination). RCM is informational.', self::LEFT + 3, $this->cursor, 7.6);

        return $this->pdfBytes();
    }

    private function rowCells(array $r): array
    {
        if ($r['cgst'] || $r['sgst']) {
            $tax = 'CGST '.$this->money($r['cgst'])."\n".'SGST '.$this->money($r['sgst']);
        } else {
            $tax = $r['tax_mode'] === 'na' ? 'NA' : '-';
        }
        $gstNo = ($r['gst_no'] ?? '') !== '' && ($r['gst_no'] ?? '') !== '0' ? $r['gst_no'] : '-';
        if (! empty($r['remarks'])) $gstNo .= "\n".$r['remarks'];

        return [
            $r['date'],
            $r['party'],
            $r['bill_no'],
            $this->money($r['amount']),
            $tax,
            $r['igst'] ? $this->money($r['igst']) : ($r['tax_mode'] === 'na' ? 'NA' : '-'),
            $r['rcm_rate'] > 0 ? $this->money($r['rcm_rate'])."%\n".$this->money($r['rcm_amount']) : '-',
            $gstNo,
        ];
    }

    private function newPage(): void
    {
        $this->pages[] = '';
        $this->currentPage = count($this->pages) - 1;
        $this->cursor = 75;
        $this->text('MONTHLY BILL REGISTER', self::LEFT, 20, 14, true, [0.03, 0.20, 0.17]);
        $this->text('Period: '.$this->dateRange.'    |    '.$this->scope, self::LEFT, 43, 9);
        $this->line(self::LEFT, 62, self::PAGE_WIDTH - self::RIGHT, 62, [0.34, 0.45, 0.55], 0.9);
    }

    private function ensureSpace(float $height): void
    {
        if ($this->cursor + $height > self::BOTTOM_LIMIT) $this->newPage();
    }

    private function groupHeading(string $name, int $count): void
    {
        $this->rect(self::LEFT, $this->cursor, 782, 23, [0.90, 0.94, 0.97]);
        $this->text($name, self::LEFT + 7, $this->cursor + 5, 9, true);
        $this->text($count.' bill(s)', self::PAGE_WIDTH - self::RIGHT - 63, $this->cursor + 5, 8, true);
        $this->cursor += 23;
    }

    private function columnHeadings(): void
    {
        $cells = ['DATE', 'PARTY', 'BILL NO.', 'AMOUNT', 'CGST / SGST', 'IGST', 'RCM', 'GST NO. / REMARKS'];
        $x = self::LEFT;
        foreach ($cells as $i => $label) {
            $w = $this->columns[$i];
            $this->rect($x, $this->cursor, $w, 21, [0.95, 0.96, 0.98]);
            $this->text($label, $x + 5, $this->cursor + 5, 7.3, true);
            $x += $w;
        }
        $this->cursor += 21;
    }

    private function drawRow(array $values, bool $total = false): void
    {
        $height = $this->rowHeight($values, $total);
        $x = self::LEFT;
        foreach ($values as $i => $value) {
            $w = $this->columns[$i];
            $this->rect($x, $this->cursor, $w, $height, $total ? [0.91, 0.95, 0.99] : [1, 1, 1]);
            $lines = $this->cellLines((string) $value, $w - 9, $total ? 7.1 : 7.45, $total);
            $y = $this->cursor + 4;
            foreach ($lines as $line) {
                $size = $total ? 7.1 : 7.45;
                $bold = $total || $i === 1;
                $tx = in_array($i, [3, 4, 5, 6], true)
                    ? $x + $w - 5 - $this->textWidth($line, $size, $bold)
                    : $x + 5;
                $this->text($line, max($x + 4, $tx), $y, $size, $bold);
                $y += 9.8;
            }
            $x += $w;
        }
        $this->cursor += $height;
    }

    private function rowHeight(array $values, bool $total): float
    {
        $max = 1;
        foreach ($values as $i => $cell) {
            $max = max($max, count($this->cellLines((string) $cell, $this->columns[$i] - 9, $total ? 7.1 : 7.45, $total)));
        }
        return max(23, $max * 9.8 + 9);
    }

    private function cellLines(string $value, float $width, float $size, bool $bold = false): array
    {
        $lines = [];
        foreach (explode("\n", str_replace("\r", '', $value)) as $paragraph) {
            $words = preg_split('/\s+/u', trim($paragraph)) ?: [];
            $line = '';
            foreach ($words as $word) {
                if ($word === '') continue;
                $candidate = $line === '' ? $word : $line.' '.$word;
                if ($this->textWidth($candidate, $size, $bold) <= $width) {
                    $line = $candidate;
                    continue;
                }
                if ($line !== '') { $lines[] = $line; $line = ''; }
                // Split unbroken GSTIN or reference if it is too long for its column.
                while ($word !== '' && $this->textWidth($word, $size, $bold) > $width) {
                    $maxChars = max(1, (int) floor($width / ($size * ($bold ? .60 : .55))));
                    $lines[] = substr($word, 0, $maxChars);
                    $word = substr($word, $maxChars);
                }
                $line = $word;
            }
            $lines[] = $line;
        }
        return $lines ?: [''];
    }

    private function textWidth(string $text, float $size, bool $bold = false): float
    {
        return strlen($this->toEncoding($text)) * $size * ($bold ? .60 : .55);
    }

    private function money(float|int|string $amount): string
    {
        return number_format((float) $amount, 2, '.', ',');
    }

    private function toEncoding(string $text): string
    {
        // PDF core fonts use WinAnsi; no external dependency or font installation.
        $text = str_replace(['₹', '·', '–', '—'], ['Rs.', '-', '-', '-'], $text);
        $converted = iconv('UTF-8', 'Windows-1252//TRANSLIT//IGNORE', $text);
        return $converted === false ? preg_replace('/[^\x20-\x7E]/', '?', $text) : $converted;
    }

    private function text(string $text, float $x, float $top, float $size = 8, bool $bold = false, array $color = [0.08, 0.13, 0.20]): void
    {
        $value = str_replace(['\\', '(', ')'], ['\\\\', '\\(', '\\)'], $this->toEncoding($text));
        $this->append(sprintf("%.3f %.3f %.3f rg BT /F%d %.2f Tf %.2f %.2f Td (%s) Tj ET\n",
            $color[0], $color[1], $color[2], $bold ? 2 : 1, $size, $x, self::PAGE_HEIGHT - $top - $size, $value));
    }

    private function rect(float $x, float $top, float $w, float $h, array $fill): void
    {
        $this->append(sprintf("%.3f %.3f %.3f rg 0.73 0.79 0.85 RG 0.45 w %.2f %.2f %.2f %.2f re B\n",
            $fill[0], $fill[1], $fill[2], $x, self::PAGE_HEIGHT - $top - $h, $w, $h));
    }

    private function line(float $x1, float $y1, float $x2, float $y2, array $stroke, float $width): void
    {
        $this->append(sprintf("%.3f %.3f %.3f RG %.2f w %.2f %.2f m %.2f %.2f l S\n",
            $stroke[0], $stroke[1], $stroke[2], $width,
            $x1, self::PAGE_HEIGHT - $y1, $x2, self::PAGE_HEIGHT - $y2));
    }

    private function append(string $command): void
    {
        $this->pages[$this->currentPage] .= $command;
    }

    private function pdfBytes(): string
    {
        $pageCount = count($this->pages);
        $objects = [];
        $objects[1] = '<< /Type /Catalog /Pages 2 0 R >>';
        $objects[3] = '<< /Type /Font /Subtype /Type1 /BaseFont /Helvetica /Encoding /WinAnsiEncoding >>';
        $objects[4] = '<< /Type /Font /Subtype /Type1 /BaseFont /Helvetica-Bold /Encoding /WinAnsiEncoding >>';
        $kids = [];
        foreach ($this->pages as $index => $content) {
            $pageId = 5 + $index * 2;
            $streamId = $pageId + 1;
            $kids[] = $pageId.' 0 R';
            $content .= sprintf("0.38 0.43 0.48 rg BT /F1 7 Tf %.2f %.2f Td (Page %d of %d) Tj ET\n",
                self::PAGE_WIDTH - 85, 18, $index + 1, $pageCount);
            $objects[$pageId] = sprintf(
                '<< /Type /Page /Parent 2 0 R /MediaBox [0 0 %.2f %.2f] /Resources << /Font << /F1 3 0 R /F2 4 0 R >> >> /Contents %d 0 R >>',
                self::PAGE_WIDTH, self::PAGE_HEIGHT, $streamId
            );
            $objects[$streamId] = '<< /Length '.strlen($content)." >>\nstream\n".$content."endstream";
        }
        $objects[2] = '<< /Type /Pages /Kids ['.implode(' ', $kids).'] /Count '.$pageCount.' >>';
        ksort($objects);

        $pdf = "%PDF-1.4\n%\xE2\xE3\xCF\xD3\n";
        $offsets = [0];
        foreach ($objects as $id => $object) {
            $offsets[$id] = strlen($pdf);
            $pdf .= $id." 0 obj\n".$object."\nendobj\n";
        }
        $xref = strlen($pdf);
        $pdf .= "xref\n0 ".(count($objects) + 1)."\n0000000000 65535 f \n";
        foreach (range(1, count($objects)) as $i) {
            $pdf .= sprintf('%010d 00000 n ', $offsets[$i])."\n";
        }
        $pdf .= "trailer\n<< /Size ".(count($objects) + 1)." /Root 1 0 R >>\nstartxref\n".$xref."\n%%EOF\n";
        return $pdf;
    }
}
