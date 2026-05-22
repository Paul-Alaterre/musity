import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class ScannerScreen extends StatelessWidget{
  const ScannerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: const Color(0xFF120D04),
        body: SafeArea(
          child: Container(
            margin: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              border: Border.all(color: const Color(0xFFC8922A), width: 1.5),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Center(
              child : MobileScanner(
                  onDetect: (capture) {
                    final barcode = capture.barcodes.first;
                    final venueId = barcode.rawValue;
                  }
              )
            ),
          ),
        )
    );
  }
}