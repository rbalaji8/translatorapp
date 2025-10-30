import 'dart:convert';
import 'package:http/http.dart' as http;

Future<String> translateText(String text, String from, String to) async {
  final url = Uri.parse('https://translate.argosopentech.com/translate');

  final response = await http.post(
    url,
    headers: {'Content-Type': 'application/json'},
    body: jsonEncode({
      'q': text,
      'source': from,
      'target': to,
      'format': 'text',
    }),
  );

  if (response.statusCode == 200) {
    final data = jsonDecode(response.body);
    return data['translatedText'];
  } else {
    throw Exception('Translation failed');
  }
}

final Map<String, String> languages = {
  'en': 'English',
  'hi': 'Hindi',
  'ta': 'Tamil',
  'fr': 'French',
  'es': 'Spanish',
};
