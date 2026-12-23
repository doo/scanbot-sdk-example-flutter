import 'package:scanbot_sdk/scanbot_sdk.dart';

DocumentScanningFlow cameraToolbarAccessibilityLabels() {
  // @Tag("Camera screen: toolbar labels")
  // Create the default configuration object.
  var configuration = DocumentScanningFlow();

  // Show the text labels below the camera screen toolbar buttons.
  var toolbar = configuration.screens.camera.toolbar;
  toolbar.importButton.title.visible = true;
  toolbar.autoSnappingModeButton.title.visible = true;
  toolbar.manualSnappingModeButton.title.visible = true;
  toolbar.torchOnButton.title.visible = true;
  toolbar.torchOffButton.title.visible = true;
  // @EndTag("Camera screen: toolbar labels")

  return configuration;
}

DocumentScanningFlow cameraNonAnimatedShutterButton() {
  // @Tag("Camera screen: non-animated shutter button")
  // Create the default configuration object.
  var configuration = DocumentScanningFlow();

  // Display the shutter button without animations.
  configuration.screens.camera.toolbar.shutterButton.mode =
      ShutterButtonMode.NON_ANIMATED;
  // @EndTag("Camera screen: non-animated shutter button")

  return configuration;
}

DocumentScanningFlow reviewReorderAccessibilityControls() {
  // @Tag("Review screen: reorder accessibility controls")
  // Create the default configuration object.
  var configuration = DocumentScanningFlow();

  // Show the menu for moving pages without drag and drop.
  configuration.screens.reorderPages.menu.visible = true;
  // @EndTag("Review screen: reorder accessibility controls")

  return configuration;
}

DocumentScanningFlow reviewZoomAccessibilityControls() {
  // @Tag("Review screen: zoom accessibility controls")
  // Create the default configuration object.
  var configuration = DocumentScanningFlow();

  // Show the button that opens the zoom and navigation controls.
  configuration.screens.review.zoomOverlay.controlButton.visible = true;
  // @EndTag("Review screen: zoom accessibility controls")

  return configuration;
}

DocumentScanningFlow croppingAccessibilityControls() {
  // @Tag("Cropping screen: accessibility controls")
  // Create the default configuration object.
  var configuration = DocumentScanningFlow();

  // Show the toolbar for moving the cropping polygon corners with buttons.
  configuration.screens.cropping.accessibilityToolbar.visible = true;
  // @EndTag("Cropping screen: accessibility controls")

  return configuration;
}

DocumentScanningFlow cameraPolygonOutlineMode() {
  // @Tag("Camera screen: polygon outline mode")
  // Create the default configuration object.
  var configuration = DocumentScanningFlow();

  // Draw the document polygon with a thin outline stroke instead of a soft shadow.
  configuration.screens.camera.polygon.outlineMode = PolygonOutlineMode.STROKE;
  // @EndTag("Camera screen: polygon outline mode")

  return configuration;
}

DocumentScanningFlow croppingPolygonOutlineMode() {
  // @Tag("Cropping screen: polygon outline mode")
  // Create the default configuration object.
  var configuration = DocumentScanningFlow();

  // Draw the cropping polygon with a thin outline stroke instead of a soft shadow.
  configuration.screens.cropping.croppingPolygonOutlineMode =
      PolygonOutlineMode.STROKE;
  // @EndTag("Cropping screen: polygon outline mode")

  return configuration;
}
