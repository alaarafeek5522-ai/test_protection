import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';

class TamperedScreen extends StatefulWidget {
  final bool isNetwork;
  const TamperedScreen({super.key, this.isNetwork = false});

  @override
  State<TamperedScreen> createState() => _TamperedScreenState();
}

class _TamperedScreenState extends State<TamperedScreen> {
  int _countdown = 5;

  @override
  void initState() {
    super.initState();
    _startCountdown();
  }

  void _startCountdown() async {
    for (int i = 5; i >= 0; i--) {
      if (!mounted) return;
      setState(() => _countdown = i);
      await Future.delayed(const Duration(seconds: 1));
    }
    exit(0); // Force close
  }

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
                color: Colors.red.withOpacity(0.1),
                border: Border.all(color: Colors.red, width: 2),
              ),
              child: const Icon(Icons.gpp_bad, size: 60, color: Colors.red),
            )
                .animate()
                .fadeIn(duration: 400.ms)
                .shake(duration: 600.ms),
            const SizedBox(height: 32),
            Text(
              widget.isNetwork ? '⚠️ NETWORK ERROR' : '❌ TAMPERED',
              style: GoogleFonts.jetBrainsMono(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: widget.isNetwork ? Colors.orange : Colors.red,
              ),
            ).animate().fadeIn(delay: 300.ms),
            const SizedBox(height: 16),
            Text(
              widget.isNetwork
                  ? 'Cannot verify signature'
                  : 'Invalid APK signature detected',
              style: GoogleFonts.jetBrainsMono(
                fontSize: 14,
                color: Colors.white54,
              ),
            ).animate().fadeIn(delay: 500.ms),
            const SizedBox(height: 48),
            Text(
              'Closing in $_countdown...',
              style: GoogleFonts.jetBrainsMono(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.red,
              ),
            ).animate(onPlay: (c) => c.repeat()).fadeIn(),
          ],
        ),
      ),
    );
  }
}
