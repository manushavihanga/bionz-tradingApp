import 'package:bionz_trade/pages/auth/login_screen.dart';
import 'package:flutter/material.dart';
import 'dart:async';

class BionzSplashScreen extends StatefulWidget {
  const BionzSplashScreen({Key? key}) : super(key: key);

  @override
  State<BionzSplashScreen> createState() => _BionzSplashScreenState();
}

class _BionzSplashScreenState extends State<BionzSplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late AnimationController _scaleController;
  late AnimationController _progressController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;
  late Animation<double> _progressAnimation;

  @override
  void initState() {
    super.initState();

    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );

    _scaleController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );

    _progressController = AnimationController(
      duration: const Duration(milliseconds: 2500),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _fadeController, curve: Curves.easeOut),
    );

    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _scaleController, curve: Curves.easeOutBack),
    );

    _progressAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _progressController, curve: Curves.easeInOut),
    );

    _fadeController.forward();
    _scaleController.forward();

    Timer(const Duration(milliseconds: 500), () {
      _progressController.forward();
    });

    // Navigate to next screen after 3 seconds
    Timer(const Duration(seconds: 5), () {
     Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => LoginScreen()));
    });
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _scaleController.dispose();
    _progressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF0a1628),
              Color(0xFF1a2942),
              Color(0xFF0f1c32),
            ],
          ),
        ),
        child: Stack(
          children: [
            // Animated particles background
            ...List.generate(12, (index) => _buildParticle(index)),
            
            // Main content
            Center(
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: ScaleTransition(
                  scale: _scaleAnimation,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Logo with glow effect
                      Container(
                        padding: const EdgeInsets.all(30),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFFff9833).withOpacity(0.3),
                              blurRadius: 60,
                              spreadRadius: 20,
                            ),
                          ],
                        ),
                        child: Image.asset(
                          'assets/Bionz.png', // Add your logo here
                          width: 280,
                          height: 280,
                        ),
                      ),
                      
                      const SizedBox(height: 50),
                      
                      // Tagline
                      const Text(
                        'BEST CRYPTO TRADING PLACE',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w300,
                          letterSpacing: 3,
                        ),
                      ),
                      
                      const SizedBox(height: 60),
                      
                      // Loading bar
                      AnimatedBuilder(
                        animation: _progressAnimation,
                        builder: (context, child) {
                          return Column(
                            children: [
                              Container(
                                width: 250,
                                height: 3,
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Stack(
                                  children: [
                                    Container(
                                      width: 250 * _progressAnimation.value,
                                      height: 3,
                                      decoration: BoxDecoration(
                                        gradient: const LinearGradient(
                                          colors: [
                                            Color(0xFFff9833),
                                            Color(0xFFffb366),
                                            Color(0xFFff9833),
                                          ],
                                        ),
                                        borderRadius: BorderRadius.circular(10),
                                        boxShadow: [
                                          BoxShadow(
                                            color: const Color(0xFFff9833)
                                                .withOpacity(0.6),
                                            blurRadius: 10,
                                            spreadRadius: 2,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 20),
                              Text(
                                'LOADING...',
                                style: TextStyle(
                                  color: Colors.white.withOpacity(0.6),
                                  fontSize: 12,
                                  letterSpacing: 2,
                                  fontWeight: FontWeight.w300,
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildParticle(int index) {
    final random = (index * 17 + 13) % 100 / 100;
    final size = 3.0 + (random * 4);
    final left = (index * 8.5) % 100;
    final delay = (index * 0.5) % 5;

    return Positioned(
      left: MediaQuery.of(context).size.width * (left / 100),
      bottom: -50,
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0.0, end: 1.0),
        duration: Duration(milliseconds: 10000 + (index * 500)),
        builder: (context, value, child) {
          return Transform.translate(
            offset: Offset(
              (index % 2 == 0 ? 20 : -20) * (value * 2 - 1),
              -MediaQuery.of(context).size.height * 1.2 * value,
            ),
            child: Opacity(
              opacity: (1 - value) * 0.6,
              child: Container(
                width: size,
                height: size,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFFff9833),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFff9833).withOpacity(0.5),
                      blurRadius: 4,
                      spreadRadius: 1,
                    ),
                  ],
                ),
              ),
            ),
          );
        },
        onEnd: () {
          setState(() {}); // Restart animation
        },
      ),
    );
  }
}