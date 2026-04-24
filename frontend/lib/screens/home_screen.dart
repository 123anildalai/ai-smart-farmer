// Main screen - big friendly UI designed for low-literacy users
// Single-action buttons with large icons

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import '../providers/plant_provider.dart';
import 'result_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  Future<void> _pickImage(BuildContext ctx, ImageSource source) async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: source, imageQuality: 80);
    if (picked == null) return;

    final file = File(picked.path);
    final provider = ctx.read<PlantProvider>();
    await provider.analyzeImage(file);

    final hasResults =
        provider.plantResult != null || provider.diseaseResult != null;

    if (ctx.mounted && provider.error == null && hasResults) {
      Navigator.push(
        ctx,
        MaterialPageRoute(builder: (_) => const ResultScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: const Color(0xFFF0F7EC),
      appBar: AppBar(
        title: Text(l10n.appTitle),
        backgroundColor: const Color(0xFF2E7D32),
        foregroundColor: Colors.white,
      ),
      body: Consumer<PlantProvider>(
        builder: (ctx, provider, _) {
          if (provider.isLoading) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const CircularProgressIndicator(color: Color(0xFF2E7D32)),
                  const SizedBox(height: 16),
                  Text(l10n.analyzing, style: const TextStyle(fontSize: 16)),
                ],
              ),
            );
          }

          return Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 20),
                Text(
                  l10n.takePlantPhoto,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 32),
                _BigButton(
                  icon: Icons.camera_alt,
                  label: l10n.takePhoto,
                  color: const Color(0xFF2E7D32),
                  onTap: () => _pickImage(context, ImageSource.camera),
                ),
                const SizedBox(height: 16),
                _BigButton(
                  icon: Icons.photo_library,
                  label: l10n.chooseGallery,
                  color: const Color(0xFF558B2F),
                  onTap: () => _pickImage(context, ImageSource.gallery),
                ),
                if (provider.error != null) ...[
                  const SizedBox(height: 20),
                  Text(
                    provider.error!,
                    style: const TextStyle(color: Colors.red, fontSize: 14),
                  ),
                ],
                if (provider.warning != null) ...[
                  const SizedBox(height: 12),
                  Text(
                    provider.warning!,
                    style: TextStyle(
                      color: Colors.orange.shade800,
                      fontSize: 13,
                    ),
                  ),
                ],
              ],
            ),
          );
        },
      ),
    );
  }
}

class _BigButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _BigButton({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: onTap,
      icon: Icon(icon, size: 32),
      label: Text(label, style: const TextStyle(fontSize: 18)),
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(vertical: 18),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    );
  }
}
