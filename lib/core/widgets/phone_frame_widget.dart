import 'package:flutter/material.dart';

class PhoneFrameWidget extends StatelessWidget {
  final Widget child;

  const PhoneFrameWidget({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 380,
        height: 780,
        decoration: BoxDecoration(
          color: const Color(0xFF1C1C1E),
          borderRadius: BorderRadius.circular(48),
          border: Border.all(
            color: const Color(0xFF3A3A3C),
            width: 8,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(80),
              blurRadius: 40,
              spreadRadius: 15,
              offset: const Offset(0, 15),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(40),
          child: Stack(
            children: [
              // The App Page
              child,
              
              // Premium Notch (iPhone 13/14 style)
              Align(
                alignment: Alignment.topCenter,
                child: Container(
                  width: 140,
                  height: 32,
                  decoration: const BoxDecoration(
                    color: Color(0xFF1C1C1E),
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(18),
                      bottomRight: Radius.circular(18),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 40,
                        height: 4,
                        decoration: BoxDecoration(
                          color: Colors.grey[800],
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                      const SizedBox(width: 8),
                      const CircleAvatar(
                        radius: 3,
                        backgroundColor: Color(0xFF2C2C2E),
                      ),
                    ],
                  ),
                ),
              ),
              
              // Bottom Home Indicator
              Align(
                alignment: Alignment.bottomCenter,
                child: Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  width: 130,
                  height: 5,
                  decoration: BoxDecoration(
                    color: Colors.grey[400]?.withAlpha(150),
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
