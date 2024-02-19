import 'package:deliver/constants/app_colors.dart';
import 'package:deliver/constants/app_icons.dart';
import 'package:deliver/constants/app_strings.dart';
import 'package:deliver/constants/text_style.dart';
import 'package:flutter/material.dart';

class AccountScreenAppBarWidget extends StatelessWidget {
  const AccountScreenAppBarWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      flexibleSpace: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.appBarGradient,
        ),
      ),
      title: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Container(
          //   color: Colors.transparent,
          alignment: Alignment.topLeft,
          child: Image.asset(
            AppIcons.deliveryIcon,
            width: 100,
            height: 100,
            //  color: AppColors.black,
          ),
        ),
        // const Row(
        //   children: [Icon(Icons.notifications_outlined), SizedBox(width: 12), Icon(Icons.search)],
        // ),
        Text(
          AppStrings.adminCapital,
          style: boldStyle(context: context),
        )
      ]),
    );
  }
}
