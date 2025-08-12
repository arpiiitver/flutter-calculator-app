import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:finalcalculator/calculator_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  // this is a controller to manage the animation's progress
  late final AnimationController _controller;
  // Animation for the rotation
  late final Animation<double> _rotationAnimation;
  // Animation for the fade effect
  late final Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(seconds: 2), // the animation will last 2 seconds
      vsync: this,
    )..forward(); // this will start the animation as soon as the screen loads

    // this will make the animation rotae full 360 degrees
    _rotationAnimation = Tween<double>(
      begin: 0.0,
      end: 2 * pi,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

    // this is the logic for transparent to opaque
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeIn));

    // create a timer that will switch the current loading screen to the CalculatorScreen after 3 seconds
    Timer(const Duration(seconds: 3), () {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => const CalculatorScreen()),
      );
    });
  }

  @override
  void dispose() {
    // It's important to dispose of the controller to free up resources
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // wrapping the icon with RotationTransition to make it spin
            RotationTransition(
              turns: _rotationAnimation,
              child: const Icon(
                Icons
                    .calculate, //I did not know that the flutter provided mulitple icons, this was pretty amazing to find out
                size: 100,
                color: Colors.orange,
              ),
            ),
            const SizedBox(height: 24),
            // wrapping the text with FadeTransition to make it fade in
            FadeTransition(
              opacity: _fadeAnimation,
              child: const Text(
                "Flutter Calculator",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
