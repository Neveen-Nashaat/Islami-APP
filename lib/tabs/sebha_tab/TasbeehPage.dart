import 'dart:math';
import 'package:flutter/material.dart';
import 'package:islami_app/tabs/sebha_tab/SebhaBody.dart';
import 'package:islami_app/tabs/sebha_tab/SebhaHeader.dart';

class TasbeehPage extends StatefulWidget {
  const TasbeehPage({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _TasbeehPageState createState() => _TasbeehPageState();
}

class _TasbeehPageState extends State<TasbeehPage> with SingleTickerProviderStateMixin {
  int count = 33;
  int zikrIndex = 0;

  final List<String> azkar = [
    "سبحان الله",
    "الحمد لله",
    "الله أكبر",
  ];

  late AnimationController controller;
  late Animation<double> rotation;

  @override
  void initState() {
    super.initState();
    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 250),
    );
    rotation = Tween<double>(begin: 0, end: pi / 40).animate(
      CurvedAnimation(parent: controller, curve: Curves.easeOut),
    );
  }

  void onSebhaTap() {
    if (count > 0) {
      setState(() {
        count--;
      });
      controller.forward(from: 0);
    }
    if (count == 0) {
      setState(() {
        zikrIndex = (zikrIndex + 1) % azkar.length;
        count = 33;
      });
    }
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // خلفية
          Positioned.fill(
            child: Image.asset(
              "assets/images/photos/backgroundsebha.png",
              fit: BoxFit.cover,
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                // الجزء العلوي
                SebhaHeader(),
                // الجزء الرئيسي (التسبيح)
                SebhaBody(
                  count: count,
                  zikr: azkar[zikrIndex],
                  rotation: rotation,
                  onTap: onSebhaTap,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}