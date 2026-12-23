import 'package:scanbot_sdk/scanbot_sdk.dart';

DocumentDataExtractorScreenConfiguration accessibilityConfiguration() {
  /** Create an instance of the default configuration */
  var configuration = DocumentDataExtractorScreenConfiguration();

  /** Show the text labels below the zoom and torch buttons in the action bar */
  configuration.actionBar.zoomButton.title.visible = true;
  configuration.actionBar.torchButton.title.visible = true;

  /** Use this configuration to start the Document Data Extractor UI */
  return configuration;
}
