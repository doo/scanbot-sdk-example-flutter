import 'package:scanbot_sdk/scanbot_sdk.dart';

MrzScannerScreenConfiguration accessibilityConfiguration() {
  /** Create an instance of the default configuration */
  var configuration = MrzScannerScreenConfiguration();

  /** Show the text labels below the zoom and torch buttons in the action bar */
  configuration.actionBar.zoomButton.title.visible = true;
  configuration.actionBar.torchButton.title.visible = true;

  /** Use this configuration to start the MRZ Scanner UI */
  return configuration;
}
