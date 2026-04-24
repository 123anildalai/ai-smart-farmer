// Displays plant info + disease analysis card
// Also has a voice button to read results aloud

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import '../providers/plant_provider.dart';
import '../services/voice_service.dart';

class ResultScreen extends StatefulWidget {
  const ResultScreen({super.key});

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  final VoiceService _voice = VoiceService();
  String? _activeVoiceLocale;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final voiceLocale = _voiceLocaleFor(
      Localizations.localeOf(context).languageCode,
    );
    if (_activeVoiceLocale != voiceLocale) {
      _activeVoiceLocale = voiceLocale;
      _voice.init(lang: voiceLocale);
    }
  }

  void _readAloud(Map? plant, Map? disease) {
    final l10n = AppLocalizations.of(context)!;
    final spokenParts = <String>[];

    if (plant != null) {
      spokenParts.add(
        l10n.speechPlant(plant['plant_name']?.toString() ?? ''),
      );
      spokenParts.add(
        l10n.speechConfidence('${plant['confidence'] ?? '0'}'),
      );
    }

    if (disease != null) {
      spokenParts.add(
        disease['disease'] == 'Healthy'
            ? l10n.speechHealthy
            : l10n.speechDisease(
                disease['disease']?.toString() ?? '',
                disease['treatment']?.toString() ?? '',
              ),
      );
    }

    if (spokenParts.isEmpty) return;

    final text = spokenParts.join(' ');
    _voice.speak(text);
  }

  String _voiceLocaleFor(String languageCode) {
    switch (languageCode) {
      case 'as':
        return 'as-IN';
      case 'bn':
        return 'bn-IN';
      case 'gu':
        return 'gu-IN';
      case 'hi':
        return 'hi-IN';
      case 'kn':
        return 'kn-IN';
      case 'ml':
        return 'ml-IN';
      case 'mr':
        return 'mr-IN';
      case 'ne':
        return 'ne-NP';
      case 'or':
        return 'or-IN';
      case 'pa':
        return 'pa-IN';
      case 'ta':
        return 'ta-IN';
      case 'te':
        return 'te-IN';
      case 'ur':
        return 'ur-IN';
      default:
        return 'en-US';
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final provider = context.watch<PlantProvider>();
    final plant = provider.plantResult;
    final disease = provider.diseaseResult;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.analysisResult),
        backgroundColor: const Color(0xFF2E7D32),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            if (provider.warning != null) ...[
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.amber.shade100,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.amber.shade300),
                ),
                child: Text(
                  provider.warning!,
                  style: const TextStyle(fontSize: 13),
                ),
              ),
              const SizedBox(height: 16),
            ],
            if (provider.selectedImage != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.file(
                  provider.selectedImage!,
                  height: 200,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            const SizedBox(height: 16),
            if (plant != null)
              _InfoCard(
                title: plant['plant_name']?.toString() ?? '',
                subtitle: "${l10n.confidenceLabel}: ${plant['confidence']}%",
                details: [
                  "${l10n.waterLabel}: ${plant['care']?['water'] ?? 'N/A'}",
                  "${l10n.sunlightLabel}: ${plant['care']?['sunlight'] ?? 'N/A'}",
                  "${l10n.growsInLabel}: ${plant['care']?['growth_days'] ?? 'N/A'} ${l10n.daysLabel}",
                ],
                color: Colors.green.shade50,
              ),
            const SizedBox(height: 12),
            if (disease != null)
              _InfoCard(
                title: disease['disease'] == 'Healthy'
                    ? l10n.healthy
                    : disease['disease']?.toString() ?? '',
                subtitle:
                    "${l10n.severityLabel}: ${disease['severity'] ?? 'N/A'}",
                details: [
                  "${l10n.treatmentLabel}: ${disease['treatment'] ?? 'N/A'}",
                ],
                color: disease['disease'] == 'Healthy'
                    ? Colors.green.shade50
                    : Colors.orange.shade50,
              ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () => _readAloud(plant, disease),
              icon: const Icon(Icons.volume_up),
              label: Text(l10n.readAloud),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1565C0),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  vertical: 14,
                  horizontal: 24,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final List<String> details;
  final Color color;

  const _InfoCard({
    required this.title,
    required this.subtitle,
    required this.details,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: color,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(subtitle, style: const TextStyle(color: Colors.grey)),
            const Divider(height: 16),
            ...details.map(
              (detail) => Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Text(detail, style: const TextStyle(fontSize: 14)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
