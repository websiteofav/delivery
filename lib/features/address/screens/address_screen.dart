import 'package:deliver/constants/app_colors.dart';
import 'package:deliver/constants/app_strings.dart';
import 'package:deliver/constants/text_style.dart';
import 'package:deliver/features/address/bloc/address_bloc.dart';
import 'package:deliver/features/admin/widgets/admin_app_bar_widget.dart';
import 'package:deliver/features/auth/bloc/auth_bloc.dart';
import 'package:deliver/utils/utils.dart';
import 'package:deliver/widgets/custom_button.dart';
import 'package:deliver/widgets/custom_textfield.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddressScreen extends StatelessWidget {
  static const String routeName = "address-screen";
  const AddressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final addressBloc = context.read<AddressBloc>();

    return Scaffold(
      appBar: const PreferredSize(
        preferredSize: Size.fromHeight(50),
        child: AdminScreenAppBarWidget(
          screenName: AddressScreen.routeName,
          title: '',
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: BlocBuilder<AuthBloc, AuthState>(
          builder: (context, state) {
            final authBloc = context.read<AuthBloc>();
            final address = authBloc.userModel?.address.trim() ?? '';
            double sum = 0;
            authBloc.userModel?.cart.map((e) => sum += (e['quantity'] * e['product']['price']).toDouble()).toList();

            return SingleChildScrollView(
              child: Column(
                children: [
                  if (address.isNotEmpty) ...[
                    const SizedBox(height: 20),
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        border: Border.all(color: AppColors.black38, width: 1.5),
                      ),
                      child: Text(address,
                          style: semiBold600Style(context: context, fontSize: 16), overflow: TextOverflow.ellipsis),
                    ),
                    const SizedBox(height: 20),
                    Text(AppStrings.or,
                        style: semiBold500Style(context: context, fontSize: 18), overflow: TextOverflow.ellipsis),
                  ],
                  const SizedBox(height: 20),
                  Form(
                    key: addressBloc.addressFormKey,
                    child: Column(children: [
                      CustomTextField(
                        controller: addressBloc.addressLine1Controller,
                        hintText: AppStrings.addAddressLine1,
                        validator: (value) {
                          if ((value?.isEmpty ?? true)) {
                            return AppStrings.required;
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 20),
                      CustomTextField(
                        controller: addressBloc.addressLine2Controller,
                        hintText: AppStrings.addAddressLine2,
                        validator: (value) {
                          if ((value?.isEmpty ?? true)) {
                            return AppStrings.required;
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 20),
                      CustomTextField(
                        controller: addressBloc.addressLine3Controller,
                        hintText: AppStrings.addAddressLine3,
                        validator: (value) {
                          if ((value?.length ?? 0) != 6 && !Utils.isNumeric(value)) {
                            return AppStrings.required;
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 20),
                      CustomTextField(
                        controller: addressBloc.addressLine4Controller,
                        hintText: AppStrings.addressLine4,
                        validator: (value) {
                          if ((value?.isEmpty ?? true)) {
                            return AppStrings.required;
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 20),
                      CustomButton(
                        text: AppStrings.pay,
                        textStyle: semiBold500Style(context: context, fontColor: AppColors.black, fontSize: 12),
                        onPressed: () {
                          if (addressBloc.addressLine1Controller.text.isNotEmpty) {
                            if (addressBloc.addressLine1Controller.text.isNotEmpty) {
                              addressBloc.add(AddAddressEvent(context: context));
                            }
                          }

                          addressBloc.add(PlaceOrderEvent(context: context, totalPrice: sum));
                        },
                        height: 50,
                        borderRadius: BorderRadius.circular(32),
                        color: AppColors.secondaryColor,
                        borderColor: AppColors.secondaryColor,
                      ),
                      const SizedBox(height: 20),
                    ]),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
