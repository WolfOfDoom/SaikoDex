import 'package:flutter/material.dart';
import 'dart:async';
import 'package:saikotilin/screens/main_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 5), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const MainScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.network(
            'https://files.catbox.moe/0qy7ox.jpg',
            fit: BoxFit.cover,
            color: Colors.black.withOpacity(0.3),
            colorBlendMode: BlendMode.darken,
          ),

          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.transparent, Colors.black.withOpacity(0.8)],
              ),
            ),
          ),

          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(flex: 3),

              const Text(
                'Saiko Tilin',
                style: TextStyle(
                  fontSize: 55,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFFFFD700),
                  letterSpacing: 4,
                  shadows: [
                    Shadow(
                      blurRadius: 20,
                      color: Colors.black,
                      offset: Offset(4, 4),
                    ),
                    Shadow(blurRadius: 30, color: Colors.amberAccent),
                  ],
                ),
              ),

              const Text(
                'POKÉDEX',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.white60,
                  letterSpacing: 12,
                  fontWeight: FontWeight.w300,
                ),
              ),

              const Spacer(),

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 30,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(50),
                  border: Border.all(color: Colors.white24),
                  color: Colors.white.withOpacity(0.05),
                ),
                child: const Text(
                  'Hello World',
                  style: TextStyle(
                    fontSize: 20,
                    color: Colors.white,
                    fontWeight: FontWeight.w100,
                    fontStyle: FontStyle.italic,
                    letterSpacing: 2,
                  ),
                ),
              ),

              const SizedBox(height: 50),

              // Indicador de carga dorado
              const CircularProgressIndicator(
                color: Color(0xFFFFD700),
                strokeWidth: 1.5,
              ),

              const SizedBox(height: 60),
            ],
          ),
        ],
      ),
    );
  }
}
