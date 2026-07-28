import 'download_helper_stub.dart'
    if (dart.library.html) 'download_helper_web.dart';

Future<void> triggerCVDownload() async {
  const String fileName = 'Sakil_Hossen_Flutter_Developer_CV.pdf';
  await downloadCVFile(fileName);
}
