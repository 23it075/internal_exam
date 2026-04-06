import 'package:flutter/material.dart';
import 'phone_frame_widget.dart';

class ResponsiveWrapper extends StatelessWidget {
  final Widget child;

  const ResponsiveWrapper({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        bool isDesktop = constraints.maxWidth > 700;
        
        return AnimatedSwitcher(
          duration: const Duration(milliseconds: 500),
          transitionBuilder: (Widget child, Animation<double> animation) {
            return FadeTransition(opacity: animation, child: child);
          },
          child: isDesktop 
            ? Scaffold(
                key: const ValueKey('DesktopView'),
                body: Container(
                  width: double.infinity,
                  height: double.infinity,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFF6200EE), Color(0xFF3700B3), Color(0xFF03DAC6)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  child: PhoneFrameWidget(child: child),
                ),
              )
            : SizedBox(
                key: const ValueKey('MobileView'),
                child: child,
              ),
        );
      },
    );
  }
}
