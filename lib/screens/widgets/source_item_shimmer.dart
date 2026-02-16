import 'package:flutter/material.dart';
import 'package:shimmer_animation/shimmer_animation.dart';

class SourceItemShimmer extends StatelessWidget {
  const SourceItemShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer(
      duration: const Duration(seconds: 3),
      interval: const Duration(seconds: 1),
      color: Colors.white,
      colorOpacity: 0.5,
      enabled: true,
      direction: const ShimmerDirection.fromLTRB(),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
        decoration: BoxDecoration(
          color: Colors.grey.shade300,
          borderRadius: BorderRadius.circular(25),
        ),
        width: 100,
        height: 36,
      ),
    );
  }
}
