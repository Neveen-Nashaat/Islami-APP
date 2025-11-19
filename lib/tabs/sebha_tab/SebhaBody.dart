import 'package:flutter/material.dart';

class SebhaBody extends StatelessWidget {
  final int count;
  final String zikr;
  final Animation<double> rotation;
  final VoidCallback onTap;

  const SebhaBody({
    super.key,
    required this.count,
    required this.zikr,
    required this.rotation,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: GestureDetector(
        onTap: onTap,
        child: Stack(
          alignment: Alignment.center,
          children: [
            AnimatedBuilder(
              animation: rotation,
              builder: (context, child) {
                return Transform.rotate(
                  angle: rotation.value,
                  child: Image.asset(
                    "assets/images/photos/SebhaBody.png",
                    width: 280,
                    height: 280,
                  ),
                );
              },
            ),
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  zikr,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  "$count",
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}