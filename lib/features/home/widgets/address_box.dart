import 'package:deliver/constants/app_colors.dart';
import 'package:deliver/constants/app_strings.dart';
import 'package:deliver/constants/text_style.dart';
import 'package:deliver/features/auth/bloc/auth_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddressBox extends StatelessWidget {
  const AddressBox({super.key});

  @override
  Widget build(BuildContext context) {
    final authBloc = context.read<AuthBloc>();
    final userModel = authBloc.userModel;
    return Container(
      height: 40,
      decoration: const BoxDecoration(gradient: AppColors.appBarGradient2),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Row(
          children: [
            const Icon(
              Icons.location_on_outlined,
              size: 20,
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(left: 5),
                child: Text("${AppStrings.deliveryTo} ${userModel?.name ?? ''}- ${userModel?.address ?? ''}",
                    overflow: TextOverflow.ellipsis,
                    style: semiBold400Style(context: context, fontColor: AppColors.black)),
              ),
            ),
            const Icon(Icons.arrow_drop_down_outlined)
          ],
        ),
      ),
    );
  }
}
