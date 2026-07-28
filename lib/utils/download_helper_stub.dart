import 'package:url_launcher/url_launcher.dart';

Future<void> downloadCVFile(String fileName) async {
  try {
    final Uri url = Uri.base.resolve('assets/assets/cv/$fileName');
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
      return;
    }
    final Uri fallback = Uri.base.resolve(fileName);
    if (await canLaunchUrl(fallback)) {
      await launchUrl(fallback, mode: LaunchMode.externalApplication);
    }
  } catch (_) {
    // Ignored fallback
  }
}
