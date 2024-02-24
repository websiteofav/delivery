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

class AccountRepository {
  final ApiStreamBaseHelper _apiStreamBaseHelper;

  AccountRepository(this._apiStreamBaseHelper);

  Future<ApiResponse> getOrders({required BuildContext context}) async {
    ApiResponse result = ApiResponse.loading('');
    try {
      final userToken = context.read<AuthBloc>().userModel?.token ?? '';
      var headers = {
        ApiConstant.contentType: ApiConstant.applicationJson,
        ApiConstant.authorization: userToken,
      };
      final response = await _apiStreamBaseHelper.streamRequest(ApiConstant.get, AppUrls.getOrders, headers);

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
