import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../services/protection_service.dart';
import 'verified_screen.dart';
import 'tampered_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  String _status = 'Initializing...';

  @override
  void initState() {
    super.initState();
    _runVerification();
  }

  Future<void> _runVerification() async {
    await Future.delayed(const Duration(seconds: 1));

    setState(() => _status = 'Reading signature...');
    await Future.delayed(const Duration(milliseconds: 800));

    setState(() => _status = 'Contacting server...');
    final result = await ProtectionService.verify();

    setState(() => _status = 'Done.');
    await Future.delayed(const Duration(milliseconds: 500));

    if (!mounted) return;

    if (result == VerificationResult.verified) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const VerifiedScreen()),
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => TamperedScreen(
            isNetwork: result == VerificationResult.networkError,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0F),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.security, size: 80, color: Colors.blueAccent)
                .animate()
                .fadeIn(duration: 600.ms)
                .scale(begin: const Offset(0.5, 0.5)),
            const SizedBox(height: 24),
            Text(
              'Test Protection',
              style: GoogleFonts.jetBrainsMono(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ).animate().fadeIn(delay: 300.ms),
            const SizedBox(height: 48),
            SizedBox(
              width: 200,
              child: LinearProgressIndicator(
                backgroundColor: Colors.white10,
                color: Colors.blueAccent,
              ),
            ).animate().fadeIn(delay: 500.ms),
            const SizedBox(height: 16),
            Text(
              _status,
              style: GoogleFonts.jetBrainsMono(
                fontSize: 13,
                color: Colors.white38,
              ),
            ).animate().fadeIn(delay: 600.ms),
          ],
        ),
      ),
    );
  }
}
