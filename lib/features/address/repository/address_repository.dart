import 'dart:convert';

import 'package:deliver/constants/api_constants.dart';
import 'package:deliver/constants/app_strings.dart';
import 'package:deliver/constants/app_urls.dart';
import 'package:deliver/features/auth/bloc/auth_bloc.dart';
import 'package:deliver/utils/api_base_stream_helper.dart';
import 'package:deliver/utils/api_base_stream_response.dart';
import 'package:deliver/utils/api_response_handler.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddressRepository {
  final ApiStreamBaseHelper _apiStreamBaseHelper;

  AddressRepository(this._apiStreamBaseHelper);

  Future<ApiResponse> saveUserAddress({required BuildContext context, required userAddress}) async {
    ApiResponse result = ApiResponse.loading('');
    try {
      final userToken = context.read<AuthBloc>().userModel?.token ?? '';
      var headers = {
        ApiConstant.contentType: ApiConstant.applicationJson,
        ApiConstant.authorization: userToken,
      };
      var body = jsonEncode({'address': userAddress});
      final response =
          await _apiStreamBaseHelper.streamRequest(ApiConstant.post, AppUrls.saveUserAddress, headers, body: body);

      if (context.mounted) {
        APIResponseHandler.handleIncomingApiResponse(
            response: response,
            context: context,
            onSuccess: () {
              result = ApiResponse.completed(response.body);
            });
      } else {
        result = ApiResponse.completed(AppStrings.someThingWentWrong);
      }
    } catch (e) {
      result = ApiResponse.error(AppStrings.someThingWentWrong);

      debugPrint("saveUserAddress --> catch error: $e");
      rethrow;
    }
    return result;
  }

  Future<ApiResponse> placeOrder(
      {required BuildContext context, required String userAddress, required double totalPrice}) async {
    ApiResponse result = ApiResponse.loading('');
    try {
      final userModel = context.read<AuthBloc>().userModel;
      final userToken = userModel?.token ?? '';
      var headers = {
        ApiConstant.contentType: ApiConstant.applicationJson,
        ApiConstant.authorization: userToken,
      };
      var body = jsonEncode({
        'cart': userModel?.cart ?? [],
        'address': userAddress,
        'totalPrice': totalPrice,
      });
      final response = await _apiStreamBaseHelper.streamRequest(ApiConstant.post, AppUrls.order, headers, body: body);

      if (context.mounted) {
        APIResponseHandler.handleIncomingApiResponse(
            response: response,
            context: context,
            onSuccess: () {
              result = ApiResponse.completed(response.body);
            });
      } else {
        result = ApiResponse.completed(AppStrings.someThingWentWrong);
      }
    } catch (e) {
      result = ApiResponse.error(AppStrings.someThingWentWrong);

      debugPrint("saveUserAddress --> catch error: $e");
      rethrow;
    }
    return result;
  }
}
