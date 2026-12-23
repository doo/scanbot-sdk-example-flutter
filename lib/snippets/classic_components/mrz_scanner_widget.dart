import 'package:material_ui/material_ui.dart';
import 'package:scanbot_sdk/scanbot_sdk.dart';

MrzScannerWidget buildMrzScannerWidget(MrzScannerWidgetController controller) {
  return MrzScannerWidget(
    controller: controller,
    // Enable or disable scanning at runtime, e.g. while a result is being handled.
    scanningEnabled: true,
    flashEnabled: false,
    scannerConfiguration: MrzScannerConfiguration(
      // Accept results with fields that failed validation.
      incompleteResultHandling: MrzIncompleteResultHandling.ACCEPT,
    ),
    // Configuration of the native finder overlay.
    finderConfiguration: MrzFinderConfiguration(
      isVisible: true,
      lineColor: Colors.red,
      lineWidth: 3,
      cornerRadius: 20,
    ),
    onMRZScannerResult: (MrzScannerResult result) async {
      // Handle the result. Images of the result are released after this callback completes.
    },
    onError: (error) {
      // Handle errors such as licensing issues or camera errors
    },
  );
}
