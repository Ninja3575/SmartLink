import 'package:flutter/material.dart';
import 'dart:math' as math;
import '../core/theme.dart';

class FloatingBlobs extends StatefulWidget {
  final Widget child;
  final int blobCount;
  final double maxBlobSize;
  final Duration animationDuration;

  const FloatingBlobs({
    super.key,
    required this.child,
    this.blobCount = 3,
    this.maxBlobSize = 100,
    this.animationDuration = const Duration(seconds: 8),
  });

  @override
  State<FloatingBlobs> createState() => _FloatingBlobsState();
}

class _FloatingBlobsState extends State<FloatingBlobs>
    with TickerProviderStateMixin {
  late List<AnimationController> _controllers;
  late List<Animation<Offset>> _animations;
  late List<Animation<double>> _scaleAnimations;
  late List<Animation<double>> _opacityAnimations;

  @override
  void initState() {
    super.initState();
    _controllers = List.generate(
      widget.blobCount,
      (index) => AnimationController(
        duration: widget.animationDuration,
        vsync: this,
      ),
    );

    _animations = _controllers.map((controller) {
      return Tween<Offset>(
        begin: Offset(
          math.Random().nextDouble() * 2 - 1,
          math.Random().nextDouble() * 2 - 1,
        ),
        end: Offset(
          math.Random().nextDouble() * 2 - 1,
          math.Random().nextDouble() * 2 - 1,
        ),
      ).animate(CurvedAnimation(
        parent: controller,
        curve: Curves.easeInOut,
      ));
    }).toList();

    _scaleAnimations = _controllers.map((controller) {
      return Tween<double>(
        begin: 0.5 + math.Random().nextDouble() * 0.5,
        end: 0.5 + math.Random().nextDouble() * 0.5,
      ).animate(CurvedAnimation(
        parent: controller,
        curve: Curves.easeInOut,
      ));
    }).toList();

    _opacityAnimations = _controllers.map((controller) {
      return Tween<double>(
        begin: 0.1 + math.Random().nextDouble() * 0.2,
        end: 0.1 + math.Random().nextDouble() * 0.2,
      ).animate(CurvedAnimation(
        parent: controller,
        curve: Curves.easeInOut,
      ));
    }).toList();

    // Start animations
    for (var controller in _controllers) {
      controller.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    for (var controller in _controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Floating blobs
        ...List.generate(widget.blobCount, (index) {
          return AnimatedBuilder(
            animation: _controllers[index],
            builder: (context, child) {
              return Positioned(
                left: MediaQuery.of(context).size.width * 0.1 +
                    _animations[index].value.dx * 100,
                top: MediaQuery.of(context).size.height * 0.1 +
                    _animations[index].value.dy * 100,
                child: Transform.scale(
                  scale: _scaleAnimations[index].value,
                  child: Opacity(
                    opacity: _opacityAnimations[index].value,
                    child: Container(
                      width: widget.maxBlobSize,
                      height: widget.maxBlobSize,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: RadialGradient(
                          colors: [
                            AppTheme.neonPurple.withOpacity(0.3),
                            AppTheme.neonPink.withOpacity(0.1),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          );
        }),
        // Main content
        widget.child,
      ],
    );
  }
}
