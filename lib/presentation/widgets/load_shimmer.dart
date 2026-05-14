import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class LoadingShimmer extends StatelessWidget {
  const LoadingShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.white.withValues(alpha: 0.3),
      highlightColor: Colors.white.withValues(alpha: 0.6),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 20),

          
            _ShimmerBox(width: 180, height: 32, borderRadius: 8),
            const SizedBox(height: 12),

            _ShimmerBox(width: 120, height: 16, borderRadius: 6),
            const SizedBox(height: 32),

            
            _ShimmerBox(width: 180, height: 180, borderRadius: 90),
            const SizedBox(height: 24),

           
            _ShimmerBox(width: 140, height: 80, borderRadius: 12),
            const SizedBox(height: 12),

           
            _ShimmerBox(width: 100, height: 20, borderRadius: 6),
            const SizedBox(height: 40),

           
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [_ShimmerTile(), _ShimmerTile(), _ShimmerTile()],
            ),
            const SizedBox(height: 40),

         
            _ShimmerBox(width: 120, height: 18, borderRadius: 6),
            const SizedBox(height: 16),

           
            SizedBox(
              height: 100,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: 6,
                separatorBuilder: (_, _) => const SizedBox(width: 12),
                itemBuilder: (_, _) =>
                    _ShimmerBox(width: 70, height: 100, borderRadius: 16),
              ),
            ),
            const SizedBox(height: 40),

            
            _ShimmerBox(width: 120, height: 18, borderRadius: 6),
            const SizedBox(height: 16),

          
            ...List.generate(
              5,
              (_) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _ShimmerBox(
                  width: double.infinity,
                  height: 60,
                  borderRadius: 16,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


class _ShimmerBox extends StatelessWidget {
  final double width;
  final double height;
  final double borderRadius;

  const _ShimmerBox({
    required this.width,
    required this.height,
    required this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(borderRadius),
      ),
    );
  }
}


class _ShimmerTile extends StatelessWidget {
  const _ShimmerTile();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _ShimmerBox(width: 60, height: 20, borderRadius: 6),
        const SizedBox(height: 8),
        _ShimmerBox(width: 40, height: 14, borderRadius: 4),
      ],
    );
  }
}
