import 'dart:convert';

import 'package:deliver/constants/api_constants.dart';
import 'package:deliver/constants/app_strings.dart';
import 'package:deliver/constants/app_urls.dart';
import 'package:deliver/features/auth/models/user_model.dart';
import 'package:deliver/utils/api_base_stream_helper.dart';
import 'package:deliver/utils/api_base_stream_response.dart';
import 'package:deliver/utils/api_response_handler.dart';
import 'package:deliver/utils/user_preferences.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class AuthRepository {
  final ApiStreamBaseHelper _apiStreamBaseHelper;

  AuthRepository(this._apiStreamBaseHelper);

  Future<ApiResponse> signUp({
    required BuildContext context,
    required String email,
    required String password,
    required String name,
  }) async {
    ApiResponse result = ApiResponse.loading('');
    try {
      var headers = {
        ApiConstant.contentType: ApiConstant.applicationJson,
      };
      UserModel userModel =
          UserModel(id: '', name: name, password: password, address: '', type: '', token: '', email: email, cart: []);
      final requestBody = userModel.toJson();
      final response =
          await _apiStreamBaseHelper.streamRequest(ApiConstant.post, AppUrls.signup, headers, body: requestBody);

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

      debugPrint("LoginRepoRz - login --> catch error: $e");
      rethrow;
    }
    return result;
  }

  Future<ApiResponse> signIn({
    required BuildContext context,
    required String email,
    required String password,
  }) async {
    ApiResponse result = ApiResponse.loading('');
    try {
      var headers = {
        ApiConstant.contentType: ApiConstant.applicationJson,
      };
      UserModel userModel =
          UserModel(id: '', name: '', password: password, address: '', type: '', token: '', email: email, cart: []);
      final requestBody = userModel.toJson();
      final response =
          await _apiStreamBaseHelper.streamRequest(ApiConstant.post, AppUrls.signIn, headers, body: requestBody);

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

      debugPrint("LoginRepoRz - login --> catch error: $e");
      rethrow;
    }
    return result;
  }

  Future<ApiResponse> getUserData(BuildContext context) async {
    ApiResponse result = ApiResponse.loading('');
    try {
      final userToken = await UserPreferences.getUserToken();
      if (userToken == null) {
        UserPreferences.setUserToken("");
      }

      var headers = {ApiConstant.contentType: ApiConstant.applicationJson, ApiConstant.authorization: userToken};

      final response = await _apiStreamBaseHelper.streamRequest(ApiConstant.get, AppUrls.checkToken, headers);

      final decodeResponse = json.decode(response.body);
      http.Response userResponse;
      if (decodeResponse) {
        userResponse = await _apiStreamBaseHelper.streamRequest(ApiConstant.get, AppUrls.getUserData, headers);
      } else {
        result = ApiResponse.error("");
        return result;
      }

      if (context.mounted) {
        APIResponseHandler.handleIncomingApiResponse(
            response: userResponse,
            context: context,
            onSuccess: () async {
              result = ApiResponse.completed(userResponse.body);
            });
      } else {
        result = ApiResponse.completed(AppStrings.someThingWentWrong);
      }
    } catch (e) {
      result = ApiResponse.error(AppStrings.someThingWentWrong);

      debugPrint("LoginRepoRz - login --> catch error: $e");
      rethrow;
    }
    return result;
  }
}
