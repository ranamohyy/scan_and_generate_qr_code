import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:url_launcher/url_launcher.dart';

class ScanCodeScreen extends StatefulWidget {
  const ScanCodeScreen({super.key});
  @override
  State<ScanCodeScreen> createState() => _MyHomePageState();
}
class _MyHomePageState extends State<ScanCodeScreen> {
  final MobileScannerController controller = MobileScannerController(
    cameraResolution: const Size(1280, 720),
    detectionSpeed: DetectionSpeed.noDuplicates,
    torchEnabled: false,
    autoStart: true,
  );
  String? scannedText;
  Future<void> _launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw 'Could not launch $url';
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(),
        title: const Text('QR Code Scanner'),
        actions: [
          IconButton(
            icon: const Icon(Icons.flash_on),
            onPressed: () => controller.toggleTorch(),
          ),
          IconButton(
            icon: const Icon(Icons.cameraswitch),
            onPressed: () => controller.switchCamera(),
          ),
        ],
      ),
      body: Stack(
        children: [
          MobileScanner(
            controller: controller,
            onDetect: (res) {
              final List<Barcode> codes = res.barcodes;
              for (final code in codes) {
                final String?barCode=code.rawValue;
                if(barCode!=null){
                setState(() {
                  scannedText = barCode;
                });
                _launchURL(barCode);
              }
            }
            },
          ),
          if (scannedText != null)
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                color: Colors.black54,
                padding: const EdgeInsets.all(16),
                child: Text(
                  'Result: $scannedText',
                  style: const TextStyle(color: Colors.white, fontSize: 18),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
