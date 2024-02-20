import 'dart:convert';
import 'dart:io';

import 'package:cloudinary_public/cloudinary_public.dart';
import 'package:deliver/constants/api_constants.dart';
import 'package:deliver/constants/app_strings.dart';
import 'package:deliver/constants/app_urls.dart';
import 'package:deliver/features/admin/models/product_model.dart';
import 'package:deliver/features/auth/bloc/auth_bloc.dart';
import 'package:deliver/features/auth/models/user_model.dart';
import 'package:deliver/utils/api_base_stream_helper.dart';
import 'package:deliver/utils/api_base_stream_response.dart';
import 'package:deliver/utils/api_response_handler.dart';
import 'package:deliver/utils/user_preferences.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;

class HomeRepository {
  final ApiStreamBaseHelper _apiStreamBaseHelper;

  HomeRepository(this._apiStreamBaseHelper);

  Future<ApiResponse> fetchCategoryProducts({
    required BuildContext context,
    required String category,
  }) async {
    ApiResponse result = ApiResponse.loading('');
    try {
      final userToken = context.read<AuthBloc>().userModel?.token ?? '';
      var headers = {
        ApiConstant.contentType: ApiConstant.applicationJson,
        ApiConstant.authorization: userToken,
      };
      final url = "${AppUrls.getCategoryProducts}?category=$category";
      final response = await _apiStreamBaseHelper.streamRequest(ApiConstant.get, url, headers);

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

  Future<ApiResponse> getAllProducts({
    required BuildContext context,
  }) async {
    ApiResponse result = ApiResponse.loading('');
    try {
      final userToken = context.read<AuthBloc>().userModel?.token ?? '';

      var headers = {
        ApiConstant.contentType: ApiConstant.applicationJson,
        ApiConstant.authorization: userToken,
      };

      final response = await _apiStreamBaseHelper.streamRequest(ApiConstant.get, AppUrls.getAllProducts, headers);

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

      debugPrint("getAllProducts catch error: $e");
      rethrow;
    }
    return result;
  }

  Future<ApiResponse> deleteProduct(BuildContext context, ProductModel model) async {
    ApiResponse result = ApiResponse.loading('');
    try {
      final userToken = await UserPreferences.getUserToken();
      if (userToken == null) {
        UserPreferences.setUserToken("");
      }

      var headers = {ApiConstant.contentType: ApiConstant.applicationJson, ApiConstant.authorization: userToken};

      final response = await _apiStreamBaseHelper.streamRequest(ApiConstant.post, AppUrls.deleteProduct, headers,
          body: jsonEncode({"id": model.id}));

      if (context.mounted) {
        APIResponseHandler.handleIncomingApiResponse(
            response: response,
            context: context,
            onSuccess: () async {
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
}

// "{"error":"Converting circular structure to JSON\n    --> starting at object with constructor 'MongoClient'\n    |     property '…"