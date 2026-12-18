import 'package:material_ui/material_ui.dart';
import 'package:scanbot_sdk/scanbot_sdk.dart';
import 'package:scanbot_sdk_example_flutter/ui/preview/credit_card_preview.dart';

import '../../../utility/utils.dart';

class RtuCreditCardScannerFeature extends StatelessWidget {
  const RtuCreditCardScannerFeature({super.key});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: const Text('Scan Credit Card'),
      onTap: () => _startCreditCardScanner(context),
    );
  }

  Future<void> _startCreditCardScanner(BuildContext context) async {
    // Always make sure you have a valid license on runtime via ScanbotSdk.getLicenseInfo()
    final isLicenseValid = await checkLicenseStatus(context);
    if (!isLicenseValid) return;

    var config = CreditCardScannerScreenConfiguration();
    // Configure the top bar mode
    config.topBar.mode = TopBarMode.SOLID;
    // Configure the top bar background color
    config.topBar.backgroundColor = ScanbotColor('#C8193C');
    // Configure the top bar status bar mode
    config.topBar.statusBarMode = StatusBarMode.LIGHT;
    // Configure the cancel button
    config.topBar.cancelButton.text = 'Cancel';
    // Configure parameters as needed.

    // An autorelease pool is required only because the result object contains image references.
    await autorelease(() async {
      var result = await ScanbotSdk.creditCard.startScanner(config);

      switch (result) {
        case Ok():

          /// if the image needs to be used later, call encodeImages() to save in buffer
          //  result.data?.encodeImages();

          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => CreditCardResultPreview(uiResult: result.value),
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
