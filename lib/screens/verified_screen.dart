import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';

class VerifiedScreen extends StatelessWidget {
  const VerifiedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0F),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.green.withOpacity(0.1),
                border: Border.all(color: Colors.green, width: 2),
              ),
              child: const Icon(Icons.verified_user,
                  size: 60, color: Colors.green),
            )
                .animate()
                .fadeIn(duration: 600.ms)
                .scale(begin: const Offset(0.3, 0.3)),
            const SizedBox(height: 32),
            Text(
              '✅ VERIFIED',
              style: GoogleFonts.jetBrainsMono(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ).animate().fadeIn(delay: 400.ms),
            const SizedBox(height: 16),
            Text(
              'Signature is authentic',
              style: GoogleFonts.jetBrainsMono(
                fontSize: 14,
                color: Colors.white54,
              ),
            ).animate().fadeIn(delay: 600.ms),
            const SizedBox(height: 8),
            Text(
              'APK integrity confirmed',
              style: GoogleFonts.jetBrainsMono(
                fontSize: 12,
                color: Colors.white30,
              ),
            ).animate().fadeIn(delay: 800.ms),
          ],
        ),
      ),
    );
  }
}
