import 'package:deliver/constants/app_colors.dart';
import 'package:deliver/constants/app_icons.dart';
import 'package:deliver/constants/text_style.dart';
import 'package:deliver/features/home/screens/category_details_screen.dart';
import 'package:flutter/material.dart';

class TopCategories extends StatelessWidget {
  const TopCategories({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 60,
      child: ListView.builder(
          itemCount: AppIcons.categoryImages.length,
          scrollDirection: Axis.horizontal,
          itemExtent: 75,
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () {
                Navigator.pushNamed(context, CategoryDetailsScreens.routeName,
                    arguments: {"category": AppIcons.categoryImages[index]['title']});
              },
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(50),
                      child: Image.asset(AppIcons.categoryImages[index]['image'] ?? '',
                          fit: BoxFit.cover, height: 40, width: 40),
                    ),
                  ),
                  Text(AppIcons.categoryImages[index]['title'] ?? '',
                      style: semiBold400Style(context: context, fontSize: 12, fontColor: AppColors.black)),
                ],
              ),
            );
          }),
    );
  }
}
