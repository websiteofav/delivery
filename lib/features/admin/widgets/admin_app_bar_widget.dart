import 'package:deliver/constants/app_colors.dart';
import 'package:deliver/constants/app_icons.dart';
import 'package:deliver/constants/app_strings.dart';
import 'package:deliver/constants/text_style.dart';
import 'package:deliver/features/admin/screen/admin_screen.dart';
import 'package:flutter/material.dart';

class AdminScreenAppBarWidget extends StatelessWidget {
  final String screenName;
  final String title;
  const AdminScreenAppBarWidget({
    super.key,
    this.screenName = AdminScreen.routeName,
    this.title = "",
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      flexibleSpace: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.appBarGradient,
        ),
      ),
      title: screenName == AdminScreen.routeName
          ? Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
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
                style: boldStyle(context: context, fontSize: 20),
              )
            ])
          : Text(title, style: semiBold500Style(context: context)),
    );
  }
}
