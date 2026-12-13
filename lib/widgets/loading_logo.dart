import 'package:flutter/material.dart';

class LoadingLogo extends StatefulWidget {
  const LoadingLogo({super.key});

  @override
  State<LoadingLogo> createState() => _LoadingLogoState();
}

class _LoadingLogoState extends State<LoadingLogo> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 1),
      vsync: this,
    )..repeat(reverse: true); // Animasi berdenyut bolak-balik

    _animation = Tween<double>(begin: 0.8, end: 1.2).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // ANIMASI LOGO ANDA
          ScaleTransition(
            scale: _animation,
            child: Image.asset(
              'assets/image/logo.png', // 👈 Path gambar Anda
              width: 100,
              height: 100,
            ),
          ),
          const SizedBox(height: 30),
          // Indikator Loading
          const CircularProgressIndicator(
            color: Color(0xFF7440C4), // Warna ungu tema Anda
          ),
          const SizedBox(height: 16),
          const Text(
            'Memuat...',
            style: TextStyle(
              color: Color(0xFF4F2896),
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}