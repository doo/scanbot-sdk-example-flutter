import 'package:logging/logging.dart';
import 'package:material_ui/material_ui.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:scanbot_sdk/scanbot_sdk.dart';

import '../ui/preview/mrz_document_preview.dart';
import '../utility/utils.dart';

/// This screen demonstrates how to integrate the classic MRZ scanner component
/// with a custom UI built on top of it.
class MrzScannerScreen extends StatefulWidget {
  const MrzScannerScreen({super.key});

  @override
  State<MrzScannerScreen> createState() => _MrzScannerScreenState();
}

class _MrzScannerScreenState extends State<MrzScannerScreen> {
  final controller = MrzScannerWidgetController();
  final scannerConfiguration = MrzScannerConfiguration(
    incompleteResultHandling: MrzIncompleteResultHandling.ACCEPT,
  );

  bool permissionGranted = false;
  bool flashEnabled = false;
  bool finderVisible = true;
  bool scanningEnabled = true;
  bool handlingResult = false;
  SBException? licenseError;

  @override
  void initState() {
    super.initState();
    _checkPermission();
  }

  Future<void> _checkPermission() async {
    final result = await Permission.camera.request();
    if (mounted) setState(() => permissionGranted = result.isGranted);
  }

  Future<void> _onResult(MrzScannerResult result) async {
    if (!mounted) return;
    if (!result.success || handlingResult) return;
    handlingResult = true;
    setState(() => scanningEnabled = false);

    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => MrzDocumentResultPreview(scannerResult: result),
      ),
    );

    // Resume scanning when the user comes back.
    handlingResult = false;
    if (mounted) setState(() => scanningEnabled = true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: scanbotAppBar(
        'Scan MRZ',
        showBackButton: true,
        context: context,
        actions: _buildAppBarActions(),
      ),
      body: SafeArea(
        child: Container(
          color: Colors.black,
          child: Stack(children: [_buildScanner()]),
        ),
      ),
    );
  }

  Widget _buildScanner() {
    if (licenseError != null) return _message(licenseError!.message);
    if (!permissionGranted) {
      return _message(
        'Camera permission not granted. Please allow camera access in the app settings to scan MRZ.',
      );
    }

    return MrzScannerWidget(
      controller: controller,
      scanningEnabled: scanningEnabled,
      flashEnabled: flashEnabled,
      scannerConfiguration: scannerConfiguration,
      finderConfiguration: MrzFinderConfiguration(
        isVisible: finderVisible,
        lineColor: scanbotRedColor,
        lineWidth: 3,
        cornerRadius: 20,
      ),
      onMRZScannerResult: _onResult,
      onError: (error) {
        if (!mounted) return;
        if (error is InvalidLicenseException) {
          setState(() => licenseError = error);
        } else {
          Logger.root.severe(error.toString());
        }
      },
    );
  }

  List<Widget> _buildAppBarActions() {
    if (!permissionGranted || licenseError != null) return const [];
    return [
      IconButton(
        tooltip: 'Toggle finder',
        onPressed: () => setState(() => finderVisible = !finderVisible),
        icon: Icon(
          finderVisible ? Icons.center_focus_strong : Icons.center_focus_weak,
          color: Colors.white,
        ),
      ),
      IconButton(
        tooltip: 'Toggle flash',
        onPressed: () => setState(() => flashEnabled = !flashEnabled),
        icon: Icon(
          flashEnabled ? Icons.flash_on : Icons.flash_off,
          color: Colors.white,
        ),
      ),
    ];
  }

  Widget _message(String text) {
    return Container(
      color: Colors.white,
      width: double.infinity,
      height: double.infinity,
      alignment: Alignment.center,
      child: Text(text, style: const TextStyle(fontSize: 16)),
    );
  }
}
