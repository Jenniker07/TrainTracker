import 'dart:convert';
import 'dart:typed_data';

import 'package:csv/csv.dart';

import 'csv_export_row.dart';

/// Serializes [rows] to CSV bytes (spec 4.8). Uses [Csv.excel] —
/// semicolon delimiter plus a UTF-8 BOM — since plain comma-delimited
/// UTF-8 without a BOM opens garbled in Excel under a German locale
/// (where comma is the decimal separator). Not spec-mandated, a
/// reasonable default worth a quick sanity check.
Uint8List buildCsvBytes(List<CsvExportRow> rows) {
  final csv = Csv.excel();
  final table = [
    CsvExportRow.header(),
    for (final row in rows) row.toRow(),
  ];
  return Uint8List.fromList(utf8.encode(csv.encode(table)));
}
