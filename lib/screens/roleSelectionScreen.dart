import 'package:flutter/material.dart';
import 'package:musity/screens/establishment/loginScreen.dart';
import 'customers/scannerScreen.dart';

class RoleSelectionScreen extends StatelessWidget {
  const RoleSelectionScreen({super.key});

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
                const Text(
                  'Je suis',
                  style: TextStyle(
                    color: Color(0xFFF5E6C0),
                    fontSize: 22,
                    fontWeight: FontWeight.w300,
                    letterSpacing: 1.2,
                  ),
                ),

                const SizedBox(height: 60),

                // Bouton Client (rempli)
                _RoleButton(
                  label: 'Client',
                  filled: true,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ScannerScreen(),
                    ),
                  )
                ),

                const SizedBox(height: 40),

                // Bouton Etablissement (contour)
                _RoleButton(
                  label: 'Un établissement',
                  filled: true,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => LoginScreen(),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      )
    );
  }
}

class _RoleButton extends StatelessWidget {
  final String label;
  final bool filled;
  final VoidCallback onTap;

  const _RoleButton({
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