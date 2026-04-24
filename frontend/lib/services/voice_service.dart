// Wraps flutter_tts + speech_to_text into a simple API
// Works with multiple Indian locales plus English

import 'package:flutter_tts/flutter_tts.dart';
import 'package:speech_to_text/speech_to_text.dart';

class VoiceService {
  final FlutterTts _tts = FlutterTts();
  final SpeechToText _stt = SpeechToText();
  bool _sttAvailable = false;
  String _sttLocaleId = "en_US";

  Future<void> init({String lang = "en-US"}) async {
    _sttAvailable = await _stt.initialize();
    _sttLocaleId = lang.replaceAll('-', '_');
    await _tts.setLanguage(lang);
    await _tts.setSpeechRate(0.5);
    await _tts.setVolume(1.0);
  }

  // Speak any text aloud
  Future<void> speak(String text) => _tts.speak(text);

  // Listen and return recognized text
  Future<String?> listen() async {
    if (!_sttAvailable) return null;
    String? result;

    await _stt.listen(
      onResult: (r) => result = r.recognizedWords,
      localeId: _sttLocaleId,
    );
    await Future.delayed(const Duration(seconds: 4));
    await _stt.stop();
    return result;
  }
}
