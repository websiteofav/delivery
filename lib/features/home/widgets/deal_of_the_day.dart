import 'package:deliver/constants/app_colors.dart';
import 'package:deliver/constants/app_icons.dart';
import 'package:deliver/constants/app_strings.dart';
import 'package:deliver/constants/text_style.dart';
import 'package:flutter/material.dart';

class DealOfTheDay extends StatelessWidget {
  const DealOfTheDay({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          alignment: Alignment.topLeft,
          child: Text(AppStrings.dealOfTheDay, style: semiBold500Style(context: context, fontSize: 20)),
        ),
        Image.network(
          AppIcons.carouselImages[2],
          height: 250,
          fit: BoxFit.fill, // fitheight
        ),
        const SizedBox(height: 4),
        Container(
          alignment: Alignment.topLeft,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            AppStrings.nameIsRequired,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: semiBold600Style(context: context, fontSize: 14),
          ),
        ),
        Container(
          alignment: Alignment.topLeft,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            AppStrings.nameIsRequired,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: semiBold400Style(context: context, fontSize: 12),
          ),
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Image.network(
                AppIcons.carouselImages[3],
                fit: BoxFit.fill,
                width: 100,
                height: 100,
              ),
              Image.network(
                AppIcons.carouselImages[3],
                fit: BoxFit.fill,
                width: 100,
                height: 100,
              ),
              Image.network(
                AppIcons.carouselImages[3],
                fit: BoxFit.fill,
                width: 100,
                height: 100,
              ),
              Image.network(
                AppIcons.carouselImages[3],
                fit: BoxFit.fill,
                width: 100,
                height: 100,
              ),
            ],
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
    );
  }
}
