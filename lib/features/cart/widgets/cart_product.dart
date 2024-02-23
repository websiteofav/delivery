import 'package:deliver/constants/app_colors.dart';
import 'package:deliver/constants/app_strings.dart';
import 'package:deliver/constants/text_style.dart';
import 'package:deliver/features/admin/models/product_model.dart';
import 'package:deliver/features/product_details/bloc/product_details_bloc.dart';
import 'package:deliver/features/product_details/screens/product_details_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CartProduct extends StatelessWidget {
  final dynamic cartProduct;

  const CartProduct({super.key, required this.cartProduct});
  @override
  Widget build(BuildContext context) {
    final productModel = ProductModel.fromMap(cartProduct['product']);
    final quantity = cartProduct['quantity'].toString();
    return Column(
      children: [
        GestureDetector(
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
        ),
        const SizedBox(height: 20),
        Container(
            margin: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: AppColors.black12,
                    border: Border.all(color: AppColors.black38, width: 2),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Row(
                    children: [
                      InkWell(
                        onTap: () {
                          context
                              .read<ProductDetailsBloc>()
                              .add(RemoveFromCart(context: context, productModel: productModel));
                        },
                        child: Container(
                          width: 36,
                          height: 32,
                          alignment: Alignment.center,
                          child: const Icon(
                            Icons.remove,
                            size: 18,
                          ),
                        ),
                      ),
                      Container(
                        width: 36,
                        height: 32,
                        alignment: Alignment.center,
                        color: AppColors.white,
                        child: Text(
                          quantity,
                          style: semiBold500Style(context: context, fontSize: 12),
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          context
                              .read<ProductDetailsBloc>()
                              .add(AddToCart(context: context, productModel: productModel));
                        },
                        child: Container(
                          width: 36,
                          height: 32,
                          alignment: Alignment.center,
                          child: const Icon(
                            Icons.add,
                            size: 18,
                          ),
                        ),
                      ),
                    ],
                  ),
                )
              ],
            )),
        const SizedBox(height: 20),
      ],
    );
  }
}
