import 'dart:convert';
import 'dart:io';

import 'package:cloudinary_public/cloudinary_public.dart';
import 'package:deliver/constants/api_constants.dart';
import 'package:deliver/constants/app_strings.dart';
import 'package:deliver/constants/app_urls.dart';
import 'package:deliver/features/account/models/order.dart';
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

class AdminRepository {
  final ApiStreamBaseHelper _apiStreamBaseHelper;

  AdminRepository(this._apiStreamBaseHelper);

  Future<ApiResponse> sellProduct({
    required BuildContext context,
    required String name,
    required String description,
    required double price,
    required int quantity,
    required String category,
    required List<File> images,
  }) async {
    ApiResponse result = ApiResponse.loading('');
    try {
      final userToken = context.read<AuthBloc>().userModel?.token ?? '';
      var headers = {
        ApiConstant.contentType: ApiConstant.applicationJson,
        ApiConstant.authorization: userToken,
      };

      final cloudinary = CloudinaryPublic(ApiConstant.cloudName, ApiConstant.uploadPreset);
      List<String> imageUrls = [];
      for (int i = 0; i < images.length; i++) {
        final cloudinaryResponse =
            await cloudinary.uploadFile(CloudinaryFile.fromFile(images[i].path, folder: name.trim()));
        imageUrls.add(cloudinaryResponse.secureUrl);
      }

      ProductModel productModel = ProductModel(
          name: name,
          description: description,
          quantity: quantity,
          images: imageUrls,
          category: category,
          price: price);

      final requestBody = productModel.toJson();
      final response =
          await _apiStreamBaseHelper.streamRequest(ApiConstant.post, AppUrls.addProduct, headers, body: requestBody);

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
      final userToken = context.read<AuthBloc>().userModel?.token ?? '';

      var headers = {
        ApiConstant.contentType: ApiConstant.applicationJson,
        ApiConstant.authorization: userToken,
      };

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

  Future<ApiResponse> getAllOrders(BuildContext context) async {
    ApiResponse result = ApiResponse.loading('');
    try {
      final userToken = context.read<AuthBloc>().userModel?.token ?? '';

      var headers = {
        ApiConstant.contentType: ApiConstant.applicationJson,
        ApiConstant.authorization: userToken,
      };

      final response = await _apiStreamBaseHelper.streamRequest(
        ApiConstant.get,
        AppUrls.getAllOrders,
        headers,
      );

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

  Future<ApiResponse> changeOrderStatus(BuildContext context, OrderModel order) async {
    ApiResponse result = ApiResponse.loading('');
    try {
      final userToken = context.read<AuthBloc>().userModel?.token ?? '';

      var headers = {
        ApiConstant.contentType: ApiConstant.applicationJson,
        ApiConstant.authorization: userToken,
      };
      var body = jsonEncode({"id": order.id});

      final response =
          await _apiStreamBaseHelper.streamRequest(ApiConstant.post, AppUrls.changeStatus, headers, body: body);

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

  Future<ApiResponse> getAnalytics(BuildContext context) async {
    ApiResponse result = ApiResponse.loading('');
    try {
      final userToken = context.read<AuthBloc>().userModel?.token ?? '';

      var headers = {
        ApiConstant.contentType: ApiConstant.applicationJson,
        ApiConstant.authorization: userToken,
      };

      final response = await _apiStreamBaseHelper.streamRequest(ApiConstant.get, AppUrls.getEarnings, headers);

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
