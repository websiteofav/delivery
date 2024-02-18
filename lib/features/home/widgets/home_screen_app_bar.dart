import 'package:deliver/constants/app_colors.dart';
import 'package:deliver/constants/app_icons.dart';
import 'package:deliver/constants/app_strings.dart';
import 'package:deliver/widgets/custom_textfield.dart';
import 'package:flutter/material.dart';

class HomeScreenAppBarWidget extends StatelessWidget {
  const HomeScreenAppBarWidget({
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
        Expanded(
          child: Container(
              //   color: Colors.transparent,
              height: 52,
              margin: EdgeInsets.only(left: 16),
              child: Material(
                elevation: 1,
                borderRadius: BorderRadius.circular(8),
                child: CustomTextField(
                  borderSide: BorderSide.none,
                  // controller: authBloc.emailController,
                  prefixIcon: InkWell(
                    onTap: () {},
                    child: Icon(
                      Icons.search,
                      color: AppColors.black,
                    ),
                  ),
                  hintText: AppStrings.search,
                  validator: (value) {},
                ),
              )),
        ),
        const SizedBox(width: 8),
        Icon(Icons.mic)
      ]),
    );
  }
}
