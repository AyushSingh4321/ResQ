import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:testnew/modules/splash/controller/splashController.dart';

class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});

  @override
  State<Splashscreen> createState() => _SplashscreenState();
}

class _SplashscreenState extends State<Splashscreen>
    with TickerProviderStateMixin {
  String displayedText = '';
  bool showCursor = true;
  bool showLoading = false;
  final String fullText = 'ResQ';
  int currentIndex = 0;
  late AnimationController _cursorController;

  @override
  void initState() {
    super.initState();
    // Initialize the controller
    Get.put(Splashcontroller());

    // Cursor blinking animation
    _cursorController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    )..repeat(reverse: true);

    _startTypewriterEffect();
  }

  void _startTypewriterEffect() async {
    // Start with cursor (reduced from 500ms to 300ms)
    await Future.delayed(const Duration(milliseconds: 300));

    // Type each letter (reduced from 600ms to 400ms between letters)
    for (int i = 0; i < fullText.length; i++) {
      if (mounted) {
        setState(() {
          displayedText = fullText.substring(0, i + 1);
        });
        await Future.delayed(
          const Duration(milliseconds: 400),
        ); // 400ms between letters
      }
    }

    // Show loading after typing is complete (reduced from 500ms to 300ms)
    await Future.delayed(const Duration(milliseconds: 300));
    if (mounted) {
      setState(() {
        showLoading = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black87,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Typewriter effect
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  displayedText,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 60,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 2.0,
                  ),
                ),
                // Blinking cursor
                AnimatedBuilder(
                  animation: _cursorController,
                  builder: (context, child) {
                    return Opacity(
                      opacity: _cursorController.value,
                      child: const Text(
                        '|',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 60,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
            const SizedBox(height: 50),
            // Loading indicator
            AnimatedOpacity(
              opacity: showLoading ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 500),
              child: const CircularProgressIndicator(color: Colors.white70),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _cursorController.dispose();
    super.dispose();
  }
}
