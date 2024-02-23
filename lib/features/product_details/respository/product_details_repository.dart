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

class ProductDetailsRepository {
  final ApiStreamBaseHelper _apiStreamBaseHelper;

  ProductDetailsRepository(this._apiStreamBaseHelper);

  Future<ApiResponse> rateAProduct(
      {required BuildContext context, required double rating, required ProductModel productModel}) async {
    ApiResponse result = ApiResponse.loading('');
    try {
      final userToken = context.read<AuthBloc>().userModel?.token ?? '';
      var headers = {
        ApiConstant.contentType: ApiConstant.applicationJson,
        ApiConstant.authorization: userToken,
      };
      var body = jsonEncode({
        'id': productModel.id,
        'rating': rating,
      });
      final response =
          await _apiStreamBaseHelper.streamRequest(ApiConstant.post, AppUrls.rateAProduct, headers, body: body);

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

  Future<ApiResponse> addToCart({required BuildContext context, required ProductModel productModel}) async {
    ApiResponse result = ApiResponse.loading('');
    try {
      final userToken = context.read<AuthBloc>().userModel?.token ?? '';
      var headers = {
        ApiConstant.contentType: ApiConstant.applicationJson,
        ApiConstant.authorization: userToken,
      };
      var body = jsonEncode({
        'id': productModel.id,
      });
      final response =
          await _apiStreamBaseHelper.streamRequest(ApiConstant.post, AppUrls.addToCart, headers, body: body);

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

      debugPrint("addToCart - addToCart --> catch error: $e");
      rethrow;
    }
    return result;
  }

  Future<ApiResponse> removeFromCart({required BuildContext context, required ProductModel productModel}) async {
    ApiResponse result = ApiResponse.loading('');
    try {
      final userToken = context.read<AuthBloc>().userModel?.token ?? '';
      var headers = {
        ApiConstant.contentType: ApiConstant.applicationJson,
        ApiConstant.authorization: userToken,
      };
      final url = "${AppUrls.removeFromCart}/${productModel.id}";

      final response = await _apiStreamBaseHelper.streamRequest(ApiConstant.delete, url, headers);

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

      debugPrint("addToCart - addToCart --> catch error: $e");
      rethrow;
    }
    return result;
  }
}

// "{"error":"Converting circular structure to JSON\n    --> starting at object with constructor 'MongoClient'\n    |     property '…"