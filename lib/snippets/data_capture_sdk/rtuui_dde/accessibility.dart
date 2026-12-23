import 'package:scanbot_sdk/scanbot_sdk.dart';

void actionBarAccessibilityLabels() {
  // @Tag("Accessibility")
  /** Create an instance of the default configuration */
  var configuration = DocumentDataExtractorScreenConfiguration();

  /** Show the text labels below the zoom and torch buttons in the action bar */
  configuration.actionBar.zoomButton.title.visible = true;
  configuration.actionBar.torchButton.title.visible = true;
  // @EndTag("Accessibility")
}
