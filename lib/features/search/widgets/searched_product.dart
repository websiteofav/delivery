import 'package:deliver/constants/app_colors.dart';
import 'package:deliver/constants/app_strings.dart';
import 'package:deliver/constants/text_style.dart';
import 'package:deliver/features/admin/models/product_model.dart';
import 'package:deliver/features/product_details/screens/product_details_screen.dart';
import 'package:deliver/widgets/starts.dart';
import 'package:flutter/material.dart';

class SearchedProduct extends StatelessWidget {
  final ProductModel productModel;
  const SearchedProduct({super.key, required this.productModel});

  @override
  Widget build(BuildContext context) {
    double averageRating = 0.0;
    if (productModel.ratings != null) {
      double totalRatings = 0.0;
      for (int i = 0; (i < productModel.ratings!.length); i++) {
        final rating = productModel.ratings![i];
        totalRatings += rating.rating;
      }
      if (totalRatings > 0) {
        averageRating = totalRatings / productModel.ratings!.length;
      }
    }
    return InkWell(
      onTap: () {
        Navigator.pushNamed(context, ProductDetailsScreen.routeName, arguments: {"productModel": productModel});
      },
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Image.network(
              productModel.images[0],
              fit: BoxFit.fitWidth,
              height: 180,
              width: 135,
            ),
          ),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Text(
                    productModel.name,
                    style: semiBold400Style(context: context, fontSize: 16),
                    maxLines: 2,
                  ),
                ),
                const SizedBox(height: 10),
                Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Stars(
                      rating: averageRating,
                    )),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Text(
                    '₹ ${productModel.price.toStringAsFixed(2)}',
                    style: boldStyle(context: context, fontSize: 20),
                    maxLines: 2,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Text(
                    AppStrings.eligibleFreeShipping,
                    style: boldStyle(context: context, fontSize: 12, fontColor: AppColors.selectedNavBarColor),
                    maxLines: 2,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Text(
                    AppStrings.inStock,
                    style: semiBold500Style(context: context, fontSize: 12, fontColor: AppColors.success),
                    maxLines: 2,
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
