import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:deliver/constants/app_colors.dart';
import 'package:deliver/constants/app_strings.dart';
import 'package:deliver/features/address/repository/address_repository.dart';
import 'package:deliver/features/auth/bloc/auth_bloc.dart';
import 'package:deliver/features/auth/models/user_model.dart';
import 'package:deliver/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';

part 'address_event.dart';
part 'address_state.dart';

class AddressBloc extends Bloc<AddressEvent, AddressState> {
  final AddressRepository addressRepository;
  final TextEditingController addressLine1Controller = TextEditingController();
  final TextEditingController addressLine2Controller = TextEditingController();
  final TextEditingController addressLine3Controller = TextEditingController();
  final TextEditingController addressLine4Controller = TextEditingController();
  final addressFormKey = GlobalKey<FormState>();

  AddressBloc(this.addressRepository) : super(AddressInitial()) {
    on<AddressEvent>((event, emit) {
      // TODO: implement event handler
    });

    on<AddAddressEvent>((event, emit) async {
      final context = event.context;

      try {
        final address =
            "${addressLine1Controller.text} ${addressLine2Controller.text} ${addressLine3Controller.text} ${addressLine4Controller.text}";
        final result = await addressRepository.saveUserAddress(context: context, userAddress: address);
        if (result.data != null) {
          if (context.mounted) {
            final authBloc = context.read<AuthBloc>();
            final UserModel? userModel = authBloc.userModel?.copyWith(address: address);
            authBloc.add(SetUserModelEvent(userModel));
          }
        }
      } catch (e) {
        if (context.mounted) {
          Utils.showSnackBar(context, e.toString());
        }
        debugPrint("RateAProduct, $e");
      }
    });
    on<PlaceOrderEvent>((event, emit) async {
      final context = event.context;

      try {
        final address =
            "${addressLine1Controller.text} ${addressLine2Controller.text} ${addressLine3Controller.text} ${addressLine4Controller.text}";
        final result =
            await addressRepository.placeOrder(context: context, userAddress: address, totalPrice: event.totalPrice);
        if (result.data != null) {
          if (context.mounted) {
            Utils.showSnackBar(context, AppStrings.orderPlaced, backgroundColor: AppColors.success);

            Navigator.pop(context);
            final authBloc = context.read<AuthBloc>();
            final UserModel? userModel = authBloc.userModel?.copyWith(cart: []);
            authBloc.add(SetUserModelEvent(userModel));
          }
        }
      } catch (e) {
        if (context.mounted) {
          Utils.showSnackBar(context, e.toString());
        }
        debugPrint("RateAProduct, $e");
      }
    });
  }
}
