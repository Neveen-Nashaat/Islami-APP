import 'package:flutter/material.dart';

class SebhaHeader extends StatelessWidget {
  const SebhaHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 20),
        Image.asset("assets/images/photos/img_header.png"),
        const SizedBox(height: 20),
        const Text(
          'سُبِّحِ اسْمَ رَبِّكَ الأَعْلَى',
          style: TextStyle(
            fontSize: 36,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 20),
        Center(child: Image.asset("assets/images/photos/headersebha.png")),
      ],
    );
  }
}