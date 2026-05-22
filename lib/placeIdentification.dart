import 'package:flutter/material.dart';
import 'scannerScreen.dart';

class PlaceIdentification extends StatelessWidget{
  const PlaceIdentification({super.key});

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
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _ScanButton(
                    label: 'Scanner le QR Code',
                    filled: true,
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ScannerScreen(),
                      ),
                    )
                ),
              ],
            ),
          ),
        ),
      )
    );
  }
}


class _ScanButton extends StatelessWidget {
  final String label;
  final bool filled;
  final VoidCallback onTap;

  const _ScanButton({
    required this.label,
    required this.filled,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 180,
        height: 56,
        decoration: BoxDecoration(
          color: filled ? const Color(0xFF2A1A04) : Colors.transparent,
          border: Border.all(color: const Color(0xFFC8922A), width: 1.5),
          borderRadius: BorderRadius.circular(14),
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: const TextStyle(
            color: Color(0xFFF5E6C0),
            fontSize: 16,
            fontWeight: FontWeight.w400,
            letterSpacing: 0.5,
          ),
        ),
      ),
    );
  }
}