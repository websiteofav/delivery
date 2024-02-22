import 'package:carousel_slider/carousel_slider.dart';
import 'package:deliver/constants/app_colors.dart';
import 'package:deliver/constants/app_icons.dart';
import 'package:deliver/constants/app_strings.dart';
import 'package:deliver/constants/text_style.dart';
import 'package:deliver/features/admin/models/product_model.dart';
import 'package:deliver/features/auth/bloc/auth_bloc.dart';
import 'package:deliver/features/home/widgets/home_screen_app_bar.dart';
import 'package:deliver/features/product_details/bloc/product_details_bloc.dart';
import 'package:deliver/widgets/custom_button.dart';
import 'package:deliver/widgets/starts.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

class ProductDetailsScreen extends StatefulWidget {
  static const String routeName = "product_details";
  final ProductModel productModel;
  const ProductDetailsScreen({super.key, required this.productModel});

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  double averageRating = 0.0;
  double userRating = 0.0;
  @override
  void initState() {
    if (widget.productModel.ratings != null) {
      double totalRatings = 0.0;
      for (int i = 0; (i < widget.productModel.ratings!.length); i++) {
        final rating = widget.productModel.ratings![i];
        totalRatings += rating.rating;
        if (rating.userId == context.read<AuthBloc>().userModel!.id) {
          userRating = rating.rating;
        }
      }
      if (totalRatings > 0) {
        averageRating = totalRatings / widget.productModel.ratings!.length;
      }
    }

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final productDetailsBloc = context.read<ProductDetailsBloc>();
    return Scaffold(
      appBar: const PreferredSize(
        preferredSize: Size.fromHeight(70),
        child: HomeScreenAppBarWidget(),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    widget.productModel.id ?? '',
                    style: semiBold400Style(context: context, fontSize: 12),
                  ),
                  Stars(rating: averageRating),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                widget.productModel.name,
                style: semiBold500Style(context: context, fontSize: 18),
              ),
              CarouselSlider(
                  items: widget.productModel.images.map((i) {
                    return Builder(
                        builder: (context) => Image.network(
                              i,
                              fit: BoxFit.contain,
                              height: 300,
                              width: double.infinity,
                            ));
                  }).toList(),
                  options: CarouselOptions(
                      viewportFraction: 1, height: 300, autoPlay: true, autoPlayInterval: const Duration(seconds: 4))),
              const SizedBox(height: 4),
              Container(
                color: AppColors.black38,
                height: 5,
              ),
              const SizedBox(height: 4),
              RichText(
                  text: TextSpan(
                      text: '${AppStrings.dealOfTheDay}:',
                      style: boldStyle(context: context, fontSize: 14),
                      children: [
                    TextSpan(
                      text: '  ₹${widget.productModel.price.toStringAsFixed(2)}',
                      style: semiBold600Style(context: context, fontSize: 20, fontColor: AppColors.red),
                    )
                  ])),
              const SizedBox(height: 4),
              Text(
                widget.productModel.description,
                style: semiBold500Style(context: context, fontSize: 12, fontColor: AppColors.black),
              ),
              const SizedBox(height: 8),
              CustomButton(
                text: AppStrings.buy,
                textStyle: semiBold500Style(context: context, fontColor: AppColors.white, fontSize: 12),
                onPressed: () {},
                height: 50,
                borderRadius: BorderRadius.circular(4),
                color: AppColors.secondaryColor,
                borderColor: AppColors.secondaryColor,
              ),
              const SizedBox(height: 12),
              CustomButton(
                text: AppStrings.addToCart,
                textStyle: semiBold500Style(context: context, fontColor: AppColors.black, fontSize: 12),
                onPressed: () {
                  context
                      .read<ProductDetailsBloc>()
                      .add(AddToCart(context: context, productModel: widget.productModel));
                },
                height: 50,
                borderRadius: BorderRadius.circular(4),
                color: AppColors.yellow,
                borderColor: AppColors.yellow,
              ),
              const SizedBox(height: 12),
              Text(
                AppStrings.rateTheProduct,
                style: boldStyle(context: context, fontSize: 20, fontColor: AppColors.black),
              ),
              RatingBar.builder(
                  initialRating: userRating,
                  minRating: 1,
                  direction: Axis.horizontal,
                  allowHalfRating: true,
                  itemBuilder: (context, _) {
                    return const Icon(
                      Icons.star,
                      color: AppColors.secondaryColor,
                    );
                  },
                  onRatingUpdate: (rating) {
                    productDetailsBloc
                        .add(RateAProduct(context: context, rating: rating, productModel: widget.productModel));
                  })
            ],
          ),
        ),
      ),
    );
  }
}
