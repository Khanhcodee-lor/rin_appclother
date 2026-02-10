import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class StaggeredTextReveal extends StatefulWidget {
  final List<Widget> children;
  final Duration duration;
  final Duration delayBetween;
  final bool loop;

  const StaggeredTextReveal({
    super.key,
    required this.children,
    this.duration = const Duration(milliseconds: 1800),
    this.delayBetween = const Duration(milliseconds: 6000),
    this.loop = false,
  });

  @override
  State<StaggeredTextReveal> createState() => _StaggeredTextRevealState();
}

class _StaggeredTextRevealState extends State<StaggeredTextReveal>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late List<Animation<double>> _animations;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration);
    final count = widget.children.length;
    final step = 1 / count;

    _animations = List.generate(count, (index) {
      return CurvedAnimation(
        parent: _controller,
        curve: Interval(
          index * step,
          (index + 1) * step,
          curve: Curves.easeInOut,
        ),
      );
    });
    if (widget.loop) {
      _controller.addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          Future.delayed(widget.delayBetween, () {
            if (mounted) {
              _controller.reset();
              _controller.forward();
            }
          });
        }
      });
    }
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (_, __) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: List.generate(widget.children.length, (index) {
            return ClipRRect(
              child: Align(
                alignment: Alignment.centerLeft,
                widthFactor: _animations[index].value,
                child: widget.children[index],
              ),
            );
          }),
        );
      },
    );
  }
}
