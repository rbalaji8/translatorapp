import 'package:flutter/material.dart';
import 'package:translatorapp/transclass.dart';
// import 'translate_service.dart'; // place your translateText() here

class TranslatorScreen extends StatefulWidget {
  const TranslatorScreen({super.key});

  @override
  State<TranslatorScreen> createState() => _TranslatorScreenState();
}

class _TranslatorScreenState extends State<TranslatorScreen> {
  final TextEditingController _controller = TextEditingController();
  String fromLang = 'en';
  String toLang = 'hi';
  String result = '';

  final Map<String, String> languages = {
    'en': 'English',
    'hi': 'Hindi',
    'ta': 'Tamil',
    'fr': 'French',
    'es': 'Spanish',
  };

  bool isLoading = false;

  void _translate() async {
    setState(() => isLoading = true);
    try {
      final translated = await translateText(_controller.text, fromLang, toLang);
      setState(() => result = translated);
    } catch (e) {
      setState(() => result = 'Error: $e');
    }
    setState(() => isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Translator')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: DropdownButton<String>(
                    value: fromLang,
                    isExpanded: true,
                    items: languages.entries.map((entry) {
                      return DropdownMenuItem(
                        value: entry.key,
                        child: Text(entry.value),
                      );
                    }).toList(),
                    onChanged: (value) => setState(() => fromLang = value!),
                  ),
                ),
                const SizedBox(width: 10),
                const Icon(Icons.arrow_forward),
                const SizedBox(width: 10),
                Expanded(
                  child: DropdownButton<String>(
                    value: toLang,
                    isExpanded: true,
                    items: languages.entries.map((entry) {
                      return DropdownMenuItem(
                        value: entry.key,
                        child: Text(entry.value),
                      );
                    }).toList(),
                    onChanged: (value) => setState(() => toLang = value!),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _controller,
              maxLines: 3,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'Enter text to translate',
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: isLoading ? null : _translate,
              child: isLoading
                  ? const CircularProgressIndicator()
                  : const Text('Translate'),
            ),
            const SizedBox(height: 20),
            Text(result, style: const TextStyle(fontSize: 18)),
          ],
        ),
      ),
    );
  }
}
