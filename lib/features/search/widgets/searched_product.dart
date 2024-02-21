import 'package:deliver/constants/app_colors.dart';
import 'package:deliver/constants/app_strings.dart';
import 'package:deliver/constants/text_style.dart';
import 'package:deliver/features/admin/models/product_model.dart';
import 'package:deliver/features/product_details/screens/product_details_screen.dart';
import 'package:deliver/widgets/starts.dart';
import 'package:flutter/material.dart';

class SearchedProduct extends StatelessWidget {
  final ProductModel product;
  const SearchedProduct({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.pushNamed(context, ProductDetailsScreen.routeName, arguments: {"productModel": product});
      },
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Image.network(
              product.images[0],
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
                    product.name,
                    style: semiBold400Style(context: context, fontSize: 16),
                    maxLines: 2,
                  ),
                ),
                const SizedBox(height: 10),
                const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 12),
                    child: Stars(
                      rating: 3,
                    )),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Text(
                    '₹ ${product.price.toStringAsFixed(2)}',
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
