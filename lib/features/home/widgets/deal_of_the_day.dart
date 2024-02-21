import 'package:deliver/constants/app_colors.dart';
import 'package:deliver/constants/app_icons.dart';
import 'package:deliver/constants/app_strings.dart';
import 'package:deliver/constants/text_style.dart';
import 'package:deliver/features/home/bloc/home_bloc.dart';
import 'package:deliver/features/product_details/screens/product_details_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DealOfTheDay extends StatefulWidget {
  const DealOfTheDay({super.key});

  @override
  State<DealOfTheDay> createState() => _DealOfTheDayState();
}

class _DealOfTheDayState extends State<DealOfTheDay> {
  @override
  void initState() {
    context.read<HomeBloc>().add(GetDealOfTheDayEvent(context));
    super.initState();
  }

  Widget build(BuildContext context) {
    return BlocBuilder<HomeBloc, HomeState>(
      builder: (context, state) {
        final homeBloc = context.read<HomeBloc>();
        final product = homeBloc.dealOfTheDay;
        if (product == null) {
          return const SizedBox();
        }
        return GestureDetector(
          onTap: () {
            Navigator.pushNamed(context, ProductDetailsScreen.routeName, arguments: {"productModel": product});
          },
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                alignment: Alignment.topLeft,
                child: Text(AppStrings.dealOfTheDay, style: semiBold500Style(context: context, fontSize: 20)),
              ),
              Image.network(
                product.images[0],
                height: 250,
                fit: BoxFit.fill, // fitheight
              ),
              const SizedBox(height: 4),
              Container(
                alignment: Alignment.topLeft,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Text(
                  '₹ ${product.price.toStringAsFixed(2)}',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: semiBold600Style(context: context, fontSize: 14),
                ),
              ),
              Container(
                alignment: Alignment.topLeft,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Text(
                  product.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: semiBold400Style(context: context, fontSize: 12),
                ),
              ),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: product.images.map((e) {
                    return Image.network(
                      e,
                      fit: BoxFit.fill,
                      width: 100,
                      height: 100,
                    );
                  }).toList(),
                  // Image.network(
                  //   AppIcons.carouselImages[3],
                  //   fit: BoxFit.fill,
                  //   width: 100,
                  //   height: 100,
                  // ),
                ),
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                alignment: Alignment.topLeft,
                child: Text(
                  AppStrings.seeAllDeals,
                  style: semiBold500Style(context: context, fontSize: 14, fontColor: AppColors.selectedNavBarColor),
                ),
              )
            ],
          ),
        );
      },
    );
  }
}
