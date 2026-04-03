// lib/shared/widgets/loading_widget.dart

import 'package:flutter/material.dart';

/// Widget loading bertema pastry dengan animasi ripple dan rotasi halus
class LoadingWidget extends StatefulWidget {
  const LoadingWidget({super.key});

  @override
  State<LoadingWidget> createState() => _LoadingWidgetState();
}

class _LoadingWidgetState extends State<LoadingWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000), // Durasi sedikit lebih lama agar lebih smooth
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final primaryColor = colorScheme.primary;

    return Center(
      child: SizedBox(
        width: 150,
        height: 150,
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Ripple 1 (Efek gelombang aroma/kehangatan)
            AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                return Opacity(
                  opacity: (1 - _controller.value).clamp(0.0, 1.0),
                  child: Container(
                    width: 40 + (_controller.value * 110),
                    height: 40 + (_controller.value * 110),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: primaryColor.withOpacity(0.5),
                        width: 2,
                      ),
                    ),
                  ),
                );
              },
            ),
            // Ripple 2 (Delayed)
            AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                final delayed = ((_controller.value + 0.5) % 1.0);
                return Opacity(
                  opacity: (1 - delayed).clamp(0.0, 1.0),
                  child: Container(
                    width: 40 + (delayed * 110),
                    height: 40 + (delayed * 110),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: primaryColor.withOpacity(0.3),
                        width: 1.5,
                      ),
                    ),
                  ),
                );
              },
            ),
            // Logo Tengah (Pastry) dengan rotasi halus
            RotationTransition(
              turns: Tween(begin: -0.05, end: 0.05).animate(
                CurvedAnimation(
                  parent: _controller,
                  curve: Curves.easeInOut,
                ),
              ),
              child: Image.asset(
                'assets/images/img_croissant.png', // Mengganti img_kol.png
                width: 80,
                height: 80,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) => Icon(
                  Icons.bakery_dining,
                  size: 60,
                  color: primaryColor,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
