import 'dart:html' as html;
import 'package:url_launcher/url_launcher.dart';

Future<void> downloadCVFile(String fileName) async {
  try {
    // In Flutter Web, asset files in pubspec.yaml are served at assets/assets/cv/<fileName>
    const String webAssetPath = 'assets/assets/cv/Sakil_Hossen_Flutter_Developer_CV.pdf';
    
    // 1. Create an HTML anchor tag with download attribute for instant browser download
    final anchor = html.AnchorElement(href: webAssetPath)
      ..setAttribute('download', fileName)
      ..style.display = 'none';
    html.document.body?.children.add(anchor);
    anchor.click();
    anchor.remove();
  } catch (e) {
    // 2. Fallback: try opening with Uri.base.resolve
    try {
      final Uri url = Uri.base.resolve('assets/assets/cv/$fileName');
      if (await canLaunchUrl(url)) {
        await launchUrl(url, mode: LaunchMode.platformDefault);
      }
    } catch (_) {
      // Ignored
    }
  }
}
