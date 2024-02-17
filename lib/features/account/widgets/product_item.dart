import 'package:deliver/constants/app_colors.dart';
import 'package:flutter/material.dart';

class ProductItem extends StatelessWidget {
  final String image;
  const ProductItem({super.key, required this.image});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      margin: EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.black12, width: 1.5),
        borderRadius: BorderRadius.circular(6),
        color: AppColors.white,
      ),
      child: Image.network(image, fit: BoxFit.fitHeight),
    );
  }
}
