import 'package:deliver/constants/app_strings.dart';
import 'package:deliver/constants/text_style.dart';
import 'package:deliver/features/auth/bloc/auth_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CartSubTotal extends StatelessWidget {
  const CartSubTotal({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        final authBloc = context.read<AuthBloc>();
        final usercart = authBloc.userModel?.cart ?? [];
        double sum = 0;
        usercart.map((e) => sum += (e['quantity'] * e['product']['price']).toDouble()).toList();

        return Container(
            margin: const EdgeInsets.symmetric(horizontal: 12),
            child: RichText(
              text: TextSpan(
                  text: AppStrings.subtotal,
                  style: semiBold400Style(context: context, fontSize: 18),
                  children: [
                    TextSpan(text: ' ${AppStrings.rupeeSymbol}$sum', style: boldStyle(context: context, fontSize: 20))
                  ]),
            ));
      },
    );
  }
}
