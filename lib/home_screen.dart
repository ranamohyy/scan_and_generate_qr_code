import 'package:flutter/material.dart';
import 'package:qr_code_generate_and_scanner/screens_for_code/generate_qr_code_screen.dart';
import 'package:qr_code_generate_and_scanner/screens_for_code/scan_qr_code_screen.dart';
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          spacing: 12,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
          ElevatedButton(
              onPressed: ()=> Navigator.push(context, MaterialPageRoute(builder: (context) => ScanCodeScreen(),),),
              child: Text("Scan Code"),),
          ElevatedButton(
              onPressed: ()=> Navigator.push(context, MaterialPageRoute(builder: (context) => GenerateQrCode(),),),
              child: Text("Generate QR Code"))

        ],),
      ),


    );
  }
}
