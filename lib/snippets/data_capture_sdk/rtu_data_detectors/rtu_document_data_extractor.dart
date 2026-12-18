import 'package:material_ui/material_ui.dart';
import 'package:scanbot_sdk/scanbot_sdk.dart';

import '../../../ui/preview/extracted_document_data_preview.dart';
import '../../../utility/utils.dart';

class RtuDocumentDataExtractorFeature extends StatelessWidget {
  const RtuDocumentDataExtractorFeature({super.key});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: const Text('Scan Document Data Extractor'),
      onTap: () => _startDocumentDataExtractor(context),
    );
  }

  Future<void> _startDocumentDataExtractor(BuildContext context) async {
    // Always make sure you have a valid license on runtime via ScanbotSdk.getLicenseInfo()
    final isLicenseValid = await checkLicenseStatus(context);
    if (!isLicenseValid) return;

    var config = DocumentDataExtractorScreenConfiguration();
    config.viewFinder.overlayColor = ScanbotColor('#C8193C');
    // Configure other parameters as needed.

    // An autorelease pool is required only because the result object contains image references.
    await autorelease(() async {
      var result = await ScanbotSdk.documentDataExtractor.startExtractorScreen(
        config,
      );
      switch (result) {
        case Ok():

          /// if the image needs to be used later, call encodeImages() to save in buffer
          //  result.data?.encodeImages();

          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) =>
                  ExtractedDocumentDataPreview(uiResult: result.value),
            ),
          );
        case Error():
          await showAlertDialog(context, title: "Error", result.error.message);
        case Cancel():
          // The user canceled the scanner, no further action is needed.
          break;
      }
    });
  }
}
