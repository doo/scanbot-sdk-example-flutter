import 'package:scanbot_sdk/scanbot_sdk.dart';

CreditCardScannerScreenConfiguration accessibilityConfiguration() {
  /** Create an instance of the default configuration */
  var configuration = CreditCardScannerScreenConfiguration();

  /** Show the text labels below the zoom and torch buttons in the action bar */
  configuration.actionBar.zoomButton.title.visible = true;
  configuration.actionBar.torchButton.title.visible = true;

  /** Use this configuration to start the Credit Card Scanner UI */
  return configuration;
}
