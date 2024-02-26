import 'package:deliver/constants/app_colors.dart';
import 'package:deliver/constants/app_strings.dart';
import 'package:deliver/constants/text_style.dart';
import 'package:deliver/widgets/custom_button.dart';
import 'package:flutter/material.dart';

class AccountButtons extends StatelessWidget {
  const AccountButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Expanded(
                child: CustomButton(
                  text: AppStrings.yourOrders,
                  textStyle: semiBold500Style(context: context, fontColor: AppColors.black, fontSize: 12),
                  onPressed: () {},
                  height: 50,
                  borderRadius: BorderRadius.circular(32),
                  color: AppColors.greyBackgroundCOlor,
                  borderColor: AppColors.greyBackgroundCOlor,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: CustomButton(
                  text: AppStrings.becomeSeller,
                  textStyle: semiBold500Style(context: context, fontColor: AppColors.black, fontSize: 12),
                  onPressed: () {},
                  height: 50,
                  borderRadius: BorderRadius.circular(32),
                  color: AppColors.greyBackgroundCOlor,
                  borderColor: AppColors.greyBackgroundCOlor,
                ),
              )
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Expanded(
                child: CustomButton(
                  text: AppStrings.logout,
                  textStyle: semiBold500Style(context: context, fontColor: AppColors.black, fontSize: 12),
                  onPressed: () {
                    
                  },
                  height: 50,
                  borderRadius: BorderRadius.circular(32),
                  color: AppColors.greyBackgroundCOlor,
                  borderColor: AppColors.greyBackgroundCOlor,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: CustomButton(
                  text: AppStrings.yourWishlist,
                  textStyle: semiBold500Style(context: context, fontColor: AppColors.black, fontSize: 12),
                  onPressed: () {},
                  height: 50,
                  borderRadius: BorderRadius.circular(32),
                  color: AppColors.greyBackgroundCOlor,
                  borderColor: AppColors.greyBackgroundCOlor,
                ),
              )
            ],
          ),
        ],
      ),
    );
  }
}
