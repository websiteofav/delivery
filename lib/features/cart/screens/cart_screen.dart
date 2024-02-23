import 'package:deliver/constants/app_colors.dart';
import 'package:deliver/constants/app_strings.dart';
import 'package:deliver/constants/text_style.dart';
import 'package:deliver/features/address/screens/address_screen.dart';
import 'package:deliver/features/auth/bloc/auth_bloc.dart';
import 'package:deliver/features/cart/widgets/cart_product.dart';
import 'package:deliver/features/cart/widgets/cart_sub_total.dart';
import 'package:deliver/features/home/widgets/address_box.dart';
import 'package:deliver/features/home/widgets/home_screen_app_bar.dart';
import 'package:deliver/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const PreferredSize(
        preferredSize: Size.fromHeight(70),
        child: HomeScreenAppBarWidget(),
      ),
      body: SingleChildScrollView(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const SizedBox(height: 20),
          const AddressBox(),
          const SizedBox(height: 20),
          const CartSubTotal(),
          const SizedBox(height: 20),
          BlocBuilder<AuthBloc, AuthState>(
            builder: (context, state) {
              final authBloc = context.read<AuthBloc>();
              final cart = authBloc.userModel?.cart ?? [];
              return cart.isEmpty
                  ? const SizedBox()
                  : Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12.0),
                      child: CustomButton(
                        text: '${AppStrings.proceedToCheckout} (${cart.length} items)',
                        textStyle: semiBold500Style(context: context, fontColor: AppColors.black, fontSize: 12),
                        onPressed: () {
                          Navigator.pushNamed(context, AddressScreen.routeName);
                        },
                        height: 50,
                        borderRadius: BorderRadius.circular(8),
                        color: AppColors.secondaryColor,
                        borderColor: AppColors.secondaryColor,
                      ),
                    );
            },
          ),
          const SizedBox(height: 8),
          Container(
            color: AppColors.black12,
            height: 1,
          ),
          const SizedBox(height: 20),
          BlocBuilder<AuthBloc, AuthState>(
            builder: (context, state) {
              final authBloc = context.read<AuthBloc>();
              final cart = authBloc.userModel?.cart ?? [];
              return ListView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: cart.length,
                  itemBuilder: ((context, index) {
                    final cartProduct = cart[index];
                    return CartProduct(
                      cartProduct: cartProduct,
                    );
                  }));
            },
          )
        ]),
      ),
    );
  }
}
