import 'dart:convert';
import 'package:http/http.dart' as http;

/// Nombre del feriado peruano en esa fecha, o null (también si no hay conexión).
Future<String?> holidayName(DateTime date) async {
  try {
    final r = await http.get(Uri.parse('https://date.nager.at/api/v3/PublicHolidays/${date.year}/PE')).timeout(const Duration(seconds: 5));
    if (r.statusCode != 200) return null;
    final key = date.toIso8601String().substring(0, 10);
    for (final h in jsonDecode(r.body) as List) {
      if (h['date'] == key) return h['localName'] as String;
    }
  } catch (_) {}
  return null;
}
