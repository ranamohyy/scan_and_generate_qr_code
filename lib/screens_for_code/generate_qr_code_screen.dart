import 'package:flutter/material.dart';
import 'package:pretty_qr_code/pretty_qr_code.dart';
class GenerateQrCode extends StatelessWidget {
  const GenerateQrCode({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          leading: BackButton(),
          title: const Text('QR Code Example'),
        ),

        body: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Center(
            child: PrettyQrView.data(
            data: 'https://flutter.dev',
              errorCorrectLevel: QrErrorCorrectLevel.M,
              decoration: const PrettyQrDecoration(
              shape: PrettyQrShape.custom(
                PrettyQrSquaresSymbol(color: Colors.pink),
                finderPattern: PrettyQrSmoothSymbol(color: Colors.green),
                alignmentPatterns: PrettyQrDotsSymbol(color: Colors.orange),
              ),

            ),
                  ),
          ),
        )


    );
  }
}
