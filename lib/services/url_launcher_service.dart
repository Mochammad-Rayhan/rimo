import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class UrlLauncherService {
  /// Membuka link YouTube atau URL eksternal lainnya
  static Future<bool> openUrl(String urlString, {BuildContext? context}) async {
    try {
      final uri = Uri.parse(urlString.trim());
      
      // Coba luncurkan via external application (aplikasi YouTube / Browser luar)
      bool launched = false;
      try {
        launched = await launchUrl(
          uri,
          mode: LaunchMode.externalApplication,
        );
      } catch (_) {
        launched = false;
      }

      // Jika gagal, coba dengan platform default
      if (!launched) {
        launched = await launchUrl(uri);
      }

      return launched;
    } catch (e) {
      if (context != null && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Gagal membuka link: $urlString'),
            backgroundColor: Colors.redAccent,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
      return false;
    }
  }
}
