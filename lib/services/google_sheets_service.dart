import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:googleapis/sheets/v4.dart' as sheets;
import 'package:googleapis_auth/auth_io.dart' as auth;

class GoogleSheetsService {
  late final String _spreadsheetId;
  late final String _sheetName;
  late final String _credentialsPath;

  GoogleSheetsService() {
    _spreadsheetId = dotenv.env['SPREADSHEET_ID'] ?? '';
    _sheetName = dotenv.env['SHEET_NAME'] ?? 'Sayfa1';
    _credentialsPath = dotenv.env['CREDENTIALS_FILE'] ?? 'assets/credentials.json';
  }

  Future<sheets.SheetsApi> _getApiClient() async {
    final jsonString = await rootBundle.loadString(_credentialsPath);
    final credentialsJson = jsonDecode(jsonString);
    final credentials = auth.ServiceAccountCredentials.fromJson(credentialsJson);
    final scopes = [sheets.SheetsApi.spreadsheetsScope];
    final client = await auth.clientViaServiceAccount(credentials, scopes);
    return sheets.SheetsApi(client);
  }

  Future<void> appendRow(List<dynamic> rowData) async {
    final api = await _getApiClient();
    final valueRange = sheets.ValueRange.fromJson({
      'values': [rowData]
    });

    await api.spreadsheets.values.append(
      valueRange,
      _spreadsheetId,
      '$_sheetName!A1',
      valueInputOption: 'USER_ENTERED',
    );
  }

  Future<List<List<String>>> readData() async {
    try {
      final api = await _getApiClient();
      final response = await api.spreadsheets.values.get(
        _spreadsheetId,
        '$_sheetName!A:D',
      );

      if (response.values == null || response.values!.isEmpty) {
        return [];
      }

      List<List<String>> data = [];
      for (var row in response.values!) {
        // En az 3 sütun (Ad, Email, Tel) olmalı
        if (row.length >= 3) {
          data.add([
            row[0].toString(),
            row[1].toString(),
            row[2].toString(),
             // 4. sütun varsa resimdir, yoksa boş string
            row.length > 3 ? row[3].toString() : '',
          ]);
        }
      }
      return data;
    } catch (e) {
      print('Google Sheets okuma hatası: $e');
      rethrow;
    }
  }
}
