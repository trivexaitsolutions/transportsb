<?php

namespace App\Support;

/**
 * Dependency-free Excel (.xlsx) exporter. The ZIP container is emitted in PHP
 * without ZipArchive / Composer packages; all user text is stored as literal
 * inline strings, preventing spreadsheet formula injection.
 */
final class BillRegisterExcel
{
    private array $entries = [];

    public function render(array $data): string
    {
        $this->entries = [];
        [$visualXml, $visualMerges] = $this->registerSheet($data);
        [$detailsXml, $detailsMerges] = $this->detailSheet($data);
        $sheets = [
            $this->worksheet($visualXml, $visualMerges, [14, 43, 23, 19, 30, 16, 21, 35], 4),
            $this->worksheet($detailsXml, $detailsMerges, [28, 15, 40, 23, 18, 16, 17, 17, 17, 17, 17, 18, 32], 4),
        ];

        $this->put('[Content_Types].xml', '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
            .'<Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types">'
            .'<Default Extension="rels" ContentType="application/vnd.openxmlformats-package.relationships+xml"/>'
            .'<Default Extension="xml" ContentType="application/xml"/>'
            .'<Override PartName="/xl/workbook.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.sheet.main+xml"/>'
            .'<Override PartName="/xl/styles.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.styles+xml"/>'
            .'<Override PartName="/xl/worksheets/sheet1.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.worksheet+xml"/>'
            .'<Override PartName="/xl/worksheets/sheet2.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.worksheet+xml"/>'
            .'<Override PartName="/docProps/core.xml" ContentType="application/vnd.openxmlformats-package.core-properties+xml"/>'
            .'<Override PartName="/docProps/app.xml" ContentType="application/vnd.openxmlformats-officedocument.extended-properties+xml"/>'
            .'</Types>');
        $this->put('_rels/.rels', '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
            .'<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">'
            .'<Relationship Id="rId1" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/officeDocument" Target="xl/workbook.xml"/>'
            .'<Relationship Id="rId2" Type="http://schemas.openxmlformats.org/package/2006/relationships/metadata/core-properties" Target="docProps/core.xml"/>'
            .'<Relationship Id="rId3" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/extended-properties" Target="docProps/app.xml"/>'
            .'</Relationships>');
        $this->put('xl/workbook.xml', '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
            .'<workbook xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main" xmlns:r="http://schemas.openxmlformats.org/officeDocument/2006/relationships">'
            .'<sheets><sheet name="Bill Register" sheetId="1" r:id="rId1"/><sheet name="Detailed Data" sheetId="2" r:id="rId2"/></sheets></workbook>');
        $this->put('xl/_rels/workbook.xml.rels', '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
            .'<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">'
            .'<Relationship Id="rId1" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/worksheet" Target="worksheets/sheet1.xml"/>'
            .'<Relationship Id="rId2" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/worksheet" Target="worksheets/sheet2.xml"/>'
            .'<Relationship Id="rId3" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/styles" Target="styles.xml"/>'
            .'</Relationships>');
        $this->put('xl/worksheets/sheet1.xml', $sheets[0]);
        $this->put('xl/worksheets/sheet2.xml', $sheets[1]);
        $this->put('xl/styles.xml', $this->styles());
        $this->put('docProps/core.xml', '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
            .'<cp:coreProperties xmlns:cp="http://schemas.openxmlformats.org/package/2006/metadata/core-properties" xmlns:dc="http://purl.org/dc/elements/1.1/">'
            .'<dc:title>Monthly Bill Register</dc:title><dc:creator>XYZ Transport</dc:creator></cp:coreProperties>');
        $this->put('docProps/app.xml', '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
            .'<Properties xmlns="http://schemas.openxmlformats.org/officeDocument/2006/extended-properties">'
            .'<Application>XYZ Transport</Application></Properties>');

        return $this->zipBytes();
    }

    private function registerSheet(array $data): array
    {
        $rows = [];
        $merges = [];
        $n = 0;
        $add = static function (string $cells, float $height = 20) use (&$rows, &$n): int {
            ++$n;
            $rows[] = '<row r="'.$n.'" ht="'.$height.'" customHeight="1">'.$cells.'</row>';
            return $n;
        };
        $add($this->textCell('A1', 'MONTHLY BILL REGISTER', 1), 31);
        $merges[] = 'A1:H1';
        $add($this->textCell('A2', 'Period: '.date('d-m-Y', strtotime($data['fromDate'])).' to '.date('d-m-Y', strtotime($data['toDate'])), 2), 23);
        $merges[] = 'A2:H2';
        $add($this->textCell('A3', 'Company: '.($data['selectedCompanyId'] ? 'Selected Company' : 'All Companies'), 2), 22);
        $merges[] = 'A3:H3';
        $add('', 10);

        $headers = ['Date', 'Party', 'Bill No.', 'Amount', 'CGST / SGST', 'IGST', 'RCM', 'GST No. / Remarks'];
        foreach ($data['groups'] as $group) {
            $row = $n + 1;
            $add($this->textCell('A'.$row, $group['name'].'  |  '.$group['totals']['count'].' bill(s)', 3), 26);
            $merges[] = 'A'.$row.':H'.$row;
            $row = $n + 1;
            $cells = '';
            foreach ($headers as $i => $header) $cells .= $this->textCell($this->col($i + 1).$row, $header, 4);
            $add($cells, 25);

            if (count($group['rows']) === 0) {
                $row = $n + 1;
                $add($this->textCell('A'.$row, 'No bills for this company in the selected period.', 5), 23);
                $merges[] = 'A'.$row.':H'.$row;
            }
            foreach ($group['rows'] as $entry) {
                $row = $n + 1;
                $tax = $entry['cgst'] || $entry['sgst']
                    ? 'CGST '.$this->money($entry['cgst']).' | SGST '.$this->money($entry['sgst'])
                    : ($entry['tax_mode'] === 'na' ? 'NA' : '-');
                $gstNo = $entry['gst_no'] !== '' && $entry['gst_no'] !== '0' ? $entry['gst_no'] : '-';
                if (! empty($entry['remarks'])) $gstNo .= ' | '.$entry['remarks'];
                $cells = $this->numberCell('A'.$row, $this->excelDate($entry['date']), 10)
                    .$this->textCell('B'.$row, $entry['party'], 5)
                    .$this->textCell('C'.$row, $entry['bill_no'], 5)
                    .$this->numberCell('D'.$row, $entry['amount'], 6)
                    .$this->textCell('E'.$row, $tax, 5)
                    .$this->textCell('F'.$row, $entry['igst'] ? $this->money($entry['igst']) : ($entry['tax_mode'] === 'na' ? 'NA' : '-'), 5)
                    .$this->textCell('G'.$row, $entry['rcm_rate'] > 0 ? $this->money($entry['rcm_rate']).'% | '.$this->money($entry['rcm_amount']) : '-', 5)
                    .$this->textCell('H'.$row, $gstNo, 5);
                $add($cells, 25);
            }

            $t = $group['totals'];
            $row = $n + 1;
            $add($this->textCell('A'.$row, 'COMPANY TOTAL - '.$t['count'].' Bill(s)', 7)
                .$this->numberCell('D'.$row, $t['amount'], 8)
                .$this->textCell('E'.$row, 'CGST '.$this->money($t['cgst']).' | SGST '.$this->money($t['sgst']), 7)
                .$this->numberCell('F'.$row, $t['igst'], 8)
                .$this->numberCell('G'.$row, $t['rcm_amount'], 8), 27);
            $merges[] = 'A'.$row.':C'.$row;
            $add('', 11);
        }

        $g = $data['grandTotals'];
        $r = $n + 1;
        $add($this->textCell('A'.$r, 'GRAND TOTAL: '.$g['count'].' bills | Freight '.$this->money($g['amount'])
            .' | Invoice Total '.$this->money($g['invoice_total']), 3), 27);
        $merges[] = 'A'.$r.':H'.$r;
        $r = $n + 1;
        $add($this->textCell('A'.$r, 'CGST '.$this->money($g['cgst']).' | SGST '.$this->money($g['sgst'])
            .' | IGST '.$this->money($g['igst'])
            .' | RCM '.$this->money($g['rcm_amount']), 7), 26);
        $merges[] = 'A'.$r.':H'.$r;
        $r = $n + 1;
        $add($this->textCell('A'.$r, 'Missing GSTIN: report defaults to CGST/SGST (50:50); not a legal tax-head determination. RCM is informational.', 9), 27);
        $merges[] = 'A'.$r.':H'.$r;

        return [implode('', $rows), $merges];
    }

    private function detailSheet(array $data): array
    {
        $rows = [];
        $merges = ['A1:M1', 'A2:M2'];
        $n = 0;
        $add = static function (string $cells, float $height = 20) use (&$rows, &$n): int {
            ++$n;
            $rows[] = '<row r="'.$n.'" ht="'.$height.'" customHeight="1">'.$cells.'</row>';
            return $n;
        };
        $add($this->textCell('A1', 'MONTHLY BILL REGISTER - DETAILED DATA', 1), 30);
        $add($this->textCell('A2', 'Selected period: '.date('d-m-Y', strtotime($data['fromDate']))
            .' to '.date('d-m-Y', strtotime($data['toDate'])), 2), 22);
        $add('', 9);
        $headers = ['Company', 'Date', 'Party', 'Bill No.', 'Freight', 'CGST', 'SGST', 'IGST', 'RCM %', 'RCM Amount', 'Other Charges', 'Invoice Total', 'GSTIN / Remarks'];
        $cells = '';
        foreach ($headers as $i => $header) $cells .= $this->textCell($this->col($i + 1).'4', $header, 4);
        $add($cells, 30);
        foreach ($data['groups'] as $group) {
            foreach ($group['rows'] as $entry) {
                $r = $n + 1;
                $values = [$group['name'], $this->excelDate($entry['date']), $entry['party'], $entry['bill_no'],
                    $entry['amount'], $entry['cgst'], $entry['sgst'], $entry['igst'],
                    $entry['rcm_rate'], $entry['rcm_amount'], $entry['other_charges'], $entry['invoice_total'],
                    ($entry['gst_no'] === '0' ? '' : $entry['gst_no']).(! empty($entry['remarks']) ? ' | '.$entry['remarks'] : '')];
                $cells = '';
                foreach ($values as $i => $value) {
                    $address = $this->col($i + 1).$r;
                    if ($i === 1) $cells .= $this->numberCell($address, $value, 10);
                    elseif ($i >= 4 && $i <= 11) $cells .= $this->numberCell($address, $value, 6);
                    else $cells .= $this->textCell($address, (string) $value, 5);
                }
                $add($cells, 23);
            }
        }
        $g = $data['grandTotals'];
        $r = $n + 1;
        $add($this->textCell('A'.$r, 'GRAND TOTAL', 7)
            .$this->numberCell('E'.$r, $g['amount'], 8)
            .$this->numberCell('F'.$r, $g['cgst'], 8)
            .$this->numberCell('G'.$r, $g['sgst'], 8)
            .$this->numberCell('H'.$r, $g['igst'], 8)
            .$this->numberCell('J'.$r, $g['rcm_amount'], 8)
            .$this->numberCell('K'.$r, $g['other_charges'], 8)
            .$this->numberCell('L'.$r, $g['invoice_total'], 8), 28);
        $merges[] = 'A'.$r.':D'.$r;
        return [implode('', $rows), $merges];
    }

    private function worksheet(string $rows, array $merges, array $widths, int $freeze): string
    {
        $cols = '';
        foreach ($widths as $i => $w) $cols .= '<col min="'.($i + 1).'" max="'.($i + 1).'" width="'.$w.'" customWidth="1"/>';
        $mergesXml = '<mergeCells count="'.count($merges).'">';
        foreach ($merges as $merge) $mergesXml .= '<mergeCell ref="'.$merge.'"/>';
        $mergesXml .= '</mergeCells>';
        return '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
            .'<worksheet xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main">'
            .'<sheetViews><sheetView workbookViewId="0"><pane ySplit="'.$freeze.'" topLeftCell="A'.($freeze + 1).'" activePane="bottomLeft" state="frozen"/></sheetView></sheetViews>'
            .'<sheetFormatPr defaultRowHeight="17"/><cols>'.$cols.'</cols><sheetData>'.$rows.'</sheetData>'
            .$mergesXml
            .'<printOptions horizontalCentered="1"/><pageMargins left="0.3" right="0.3" top="0.5" bottom="0.5" header="0.2" footer="0.2"/>'
            .'<pageSetup orientation="landscape" paperSize="9" fitToWidth="1" fitToHeight="0"/>'
            .'</worksheet>';
    }

    private function textCell(string $address, string $text, int $style): string
    {
        $safe = htmlspecialchars($this->cleanXml($text), ENT_XML1 | ENT_QUOTES, 'UTF-8');
        return '<c r="'.$address.'" s="'.$style.'" t="inlineStr"><is><t xml:space="preserve">'.$safe.'</t></is></c>';
    }

    private function numberCell(string $address, float|int|string $value, int $style): string
    {
        if (! is_numeric($value)) $value = 0;
        return '<c r="'.$address.'" s="'.$style.'"><v>'.(string) (0 + $value).'</v></c>';
    }

    private function excelDate(string $text): int
    {
        $date = \DateTimeImmutable::createFromFormat('!d-m-Y', $text);
        if (! $date) return 0;
        return (int) \DateTimeImmutable::createFromFormat('!Y-m-d', '1899-12-30')->diff($date)->format('%r%a');
    }

    private function cleanXml(string $text): string
    {
        return preg_replace('/[\x00-\x08\x0B\x0C\x0E-\x1F]/u', '', $text) ?? '';
    }

    private function money(float|int|string $value): string
    {
        return number_format((float) $value, 2, '.', ',');
    }

    private function col(int $index): string
    {
        $result = '';
        while ($index > 0) {
            $result = chr(65 + ($index - 1) % 26).$result;
            $index = intdiv($index - 1, 26);
        }
        return $result;
    }

    private function styles(): string
    {
        return <<<'XML'
<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<styleSheet xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main">
<numFmts count="2"><numFmt numFmtId="164" formatCode="#,##0.00"/><numFmt numFmtId="165" formatCode="dd-mm-yyyy"/></numFmts>
<fonts count="4"><font><sz val="10"/><name val="Arial"/></font><font><b/><sz val="15"/><color rgb="FF065F46"/><name val="Arial"/></font><font><b/><sz val="10"/><name val="Arial"/></font><font><sz val="10"/><color rgb="FF64748B"/><name val="Arial"/></font></fonts>
<fills count="5"><fill><patternFill patternType="none"/></fill><fill><patternFill patternType="gray125"/></fill><fill><patternFill patternType="solid"><fgColor rgb="FFE5EEF5"/><bgColor indexed="64"/></patternFill></fill><fill><patternFill patternType="solid"><fgColor rgb="FFEDF3F8"/><bgColor indexed="64"/></patternFill></fill><fill><patternFill patternType="solid"><fgColor rgb="FFE7F2FF"/><bgColor indexed="64"/></patternFill></fill></fills>
<borders count="2"><border><left/><right/><top/><bottom/><diagonal/></border><border><left style="thin"><color rgb="FFBEC9D6"/></left><right style="thin"><color rgb="FFBEC9D6"/></right><top style="thin"><color rgb="FFBEC9D6"/></top><bottom style="thin"><color rgb="FFBEC9D6"/></bottom><diagonal/></border></borders>
<cellStyleXfs count="1"><xf numFmtId="0" fontId="0" fillId="0" borderId="0"/></cellStyleXfs>
<cellXfs count="11">
<xf numFmtId="0" fontId="0" fillId="0" borderId="0" xfId="0"/>
<xf numFmtId="0" fontId="1" fillId="0" borderId="0" xfId="0" applyFont="1"/>
<xf numFmtId="0" fontId="3" fillId="0" borderId="0" xfId="0" applyFont="1"/>
<xf numFmtId="0" fontId="2" fillId="2" borderId="1" xfId="0" applyFill="1" applyBorder="1"/>
<xf numFmtId="0" fontId="2" fillId="3" borderId="1" xfId="0" applyFill="1" applyBorder="1"/>
<xf numFmtId="0" fontId="0" fillId="0" borderId="1" xfId="0" applyBorder="1"><alignment vertical="center" wrapText="1"/></xf>
<xf numFmtId="164" fontId="0" fillId="0" borderId="1" xfId="0" applyNumberFormat="1" applyBorder="1"><alignment horizontal="right" vertical="center"/></xf>
<xf numFmtId="0" fontId="2" fillId="4" borderId="1" xfId="0" applyFill="1" applyBorder="1"/>
<xf numFmtId="164" fontId="2" fillId="4" borderId="1" xfId="0" applyNumberFormat="1" applyFill="1" applyBorder="1"><alignment horizontal="right" vertical="center"/></xf>
<xf numFmtId="0" fontId="3" fillId="0" borderId="0" xfId="0" applyFont="1"/>
<xf numFmtId="165" fontId="0" fillId="0" borderId="1" xfId="0" applyNumberFormat="1" applyBorder="1"><alignment horizontal="center" vertical="center"/></xf>
</cellXfs><cellStyles count="1"><cellStyle name="Normal" xfId="0" builtinId="0"/></cellStyles></styleSheet>
XML;
    }

    private function put(string $path, string $data): void
    {
        $this->entries[$path] = $data;
    }

    private function zipBytes(): string
    {
        $result = '';
        $central = '';
        foreach ($this->entries as $name => $data) {
            $offset = strlen($result);
            $size = strlen($data);
            $crc = crc32($data);
            $length = strlen($name);
            $result .= pack('VvvvvvVVVvv', 0x04034b50, 20, 0, 0, 0, 0, $crc, $size, $size, $length, 0).$name.$data;
            $central .= pack('VvvvvvvVVVvvvvvVV', 0x02014b50, 20, 20, 0, 0, 0, 0,
                $crc, $size, $size, $length, 0, 0, 0, 0, 0, $offset).$name;
        }
        $centralStart = strlen($result);
        $count = count($this->entries);
        $result .= $central;
        $result .= pack('VvvvvVVv', 0x06054b50, 0, 0, $count, $count, strlen($central), $centralStart, 0);
        return $result;
    }
}
