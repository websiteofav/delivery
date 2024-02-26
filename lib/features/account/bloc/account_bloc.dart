import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:deliver/features/account/models/order.dart';
import 'package:deliver/features/account/respository/account_repository.dart';
import 'package:deliver/features/admin/models/product_model.dart';
import 'package:deliver/features/auth/screens/auth_screen.dart';
import 'package:deliver/utils/api_base_stream_response.dart';
import 'package:deliver/utils/user_preferences.dart';
import 'package:deliver/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';

part 'account_event.dart';
part 'account_state.dart';

class AccountBloc extends Bloc<AccountEvent, AccountState> {
  final AccountRepository accountRepository;
  List<OrderModel> orderedProducts = [];
  AccountBloc(this.accountRepository) : super(AccountInitial()) {
    on<AccountEvent>((event, emit) {
      // TODO: implement event handler
    });
    on<GetOrders>((event, emit) async {
      final context = event.context;

      try {
        ApiResponse result = await accountRepository.getOrders(context: context);
        if (result.data != null) {
          if (context.mounted) {
            orderedProducts = [];
            final decodedResponse = jsonDecode(result.data);
            for (int i = 0; i < decodedResponse.length; i++) {
              orderedProducts.add(OrderModel.fromJson(jsonEncode(jsonDecode(result.data)[i])));
            }
          }
          emit(AccountLoaded());
        } else {
          emit(AccountError());
        }
      } catch (e) {
        emit(AccountError());
        if (context.mounted) {
          Utils.showSnackBar(context, e.toString());
        }
        debugPrint("AuthSignUpEvent, $e");
      }
    });
    on<LogoutEvent>((event, emit) async {
      final context = event.context;

      try {
        await UserPreferences.setUserToken('');
        if (context.mounted) {
          Navigator.pushNamedAndRemoveUntil(context, AuthScreen.routeName, (route) => false);
        }
      } catch (e) {
        emit(AccountError());
        if (context.mounted) {
          Utils.showSnackBar(context, e.toString());
        }
        debugPrint("AuthSignUpEvent, $e");
      }
    });
  }
}
