import 'package:material_ui/material_ui.dart';
import 'package:scanbot_sdk/scanbot_sdk.dart';

CheckScannerWidget buildCheckScannerWidget(
  CheckScannerWidgetController controller,
) {
  return CheckScannerWidget(
    controller: controller,
    // Enable or disable scanning at runtime, e.g. while a result is being handled.
    scanningEnabled: true,
    flashEnabled: false,
    scannerConfiguration: CheckScannerConfiguration(
      // Optional. By default all check standards are accepted.
      acceptedCheckStandards: [CheckStandard.USA, CheckStandard.FRA],
      // Also return the cropped image of the check.
      documentDetectionMode: CheckDocumentDetectionMode.DETECT_AND_CROP_DOCUMENT,
    ),
    // Configuration of the native finder overlay.
    finderConfiguration: CheckFinderConfiguration(
      isVisible: true,
      lineColor: Colors.red,
      lineWidth: 3,
      cornerRadius: 20,
    ),
    onCheckScannerResult: (CheckScanningResult result) async {
      // Handle the result. Images of the result are released after this callback completes.
    },
    onError: (error) {
      // Handle errors such as licensing issues or camera errors
    },
  );
}
