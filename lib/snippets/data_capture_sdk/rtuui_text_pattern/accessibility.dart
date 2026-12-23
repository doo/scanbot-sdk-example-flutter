import 'package:scanbot_sdk/scanbot_sdk.dart';

TextPatternScannerScreenConfiguration accessibilityConfiguration() {
  /** Create an instance of the default configuration */
  var configuration = TextPatternScannerScreenConfiguration();

  /** Show the text labels below the zoom and torch buttons in the action bar */
  configuration.actionBar.zoomButton.title.visible = true;
  configuration.actionBar.torchButton.title.visible = true;

  /** Use this configuration to start the Text Pattern Scanner UI */
  return configuration;
}
