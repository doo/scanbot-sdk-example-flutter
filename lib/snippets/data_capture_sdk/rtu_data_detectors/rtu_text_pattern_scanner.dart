import 'package:material_ui/material_ui.dart';
import 'package:scanbot_sdk/scanbot_sdk.dart';

import '../../../ui/preview/text_pattern_preview.dart';
import '../../../utility/utils.dart';

class RtuTextPatternScannerFeature extends StatelessWidget {
  const RtuTextPatternScannerFeature({super.key});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: const Text('Scan Text Pattern'),
      onTap: () => _startTextPatternScanner(context),
    );
  }

  Future<void> _startTextPatternScanner(BuildContext context) async {
    // Always make sure you have a valid license on runtime via ScanbotSdk.getLicenseInfo()
    final isLicenseValid = await checkLicenseStatus(context);
    if (!isLicenseValid) return;

    var config = TextPatternScannerScreenConfiguration();
    // Show the top user guidance
    config.topUserGuidance.visible = true;
    // Customize the top user guidance
    config.topUserGuidance.title.text = 'Customized title';
    // Set the validator
    config.scannerConfiguration.validator = PatternContentValidator(
      // Set a text pattern (e.g., 4 digits)
      pattern: r'^[0-9]{4}$',
      patternGrammar: PatternGrammar.REGEX,
      matchSubstring: true,
    );
    // Configure parameters as needed.

    var result = await ScanbotSdk.textPattern.startScanner(config);
    switch (result) {
      case Ok():
        await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => TextPatternScannerUiResultPreview(result.value),
          ),
        );
      case Error():
        await showAlertDialog(context, title: "Error", result.error.message);
      case Cancel():
        // The user canceled the scanner, no further action is needed.
        break;
    }
  }
}
