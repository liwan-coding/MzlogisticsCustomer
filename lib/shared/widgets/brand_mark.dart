import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';

class BrandMark extends StatelessWidget {
  const BrandMark({
    super.key,
    this.size = 40,
    this.light = false,
  });

  final double size;
  final bool light;

  @override
  Widget build(BuildContext context) {
    final border = light ? AppColors.white : AppColors.ink;
    final stripe = light ? AppColors.white : AppColors.orange;
    return Container(
      width: size,
      height: size,
      padding: EdgeInsets.all(size * 0.18),
      decoration: BoxDecoration(
        color: light ? const Color(0x1AFFFFFF) : AppColors.white,
        border: Border.all(color: border, width: 1.2),
      ),
      child: Row(
        children: [
          for (var i = 0; i < 3; i++) ...[
            if (i > 0) SizedBox(width: size * 0.08),
            Expanded(child: ColoredBox(color: stripe)),
          ],
        ],
      ),
    );
  }
}
