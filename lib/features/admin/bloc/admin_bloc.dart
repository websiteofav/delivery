import 'dart:convert';
import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:deliver/constants/app_colors.dart';
import 'package:deliver/constants/app_strings.dart';
import 'package:deliver/features/admin/models/product_model.dart';
import 'package:deliver/features/admin/repository/admin_repository.dart';
import 'package:deliver/utils/api_base_stream_response.dart';
import 'package:deliver/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';

part 'admin_event.dart';
part 'admin_state.dart';

class AdminBloc extends Bloc<AdminEvent, AdminState> {
  AdminRepository adminRepository;
  final TextEditingController productNameController = TextEditingController();
  final TextEditingController productDescriptionController = TextEditingController();
  final TextEditingController productPriceController = TextEditingController();
  final TextEditingController productQuantityController = TextEditingController();
  final addProductFormKey = GlobalKey<FormState>();
  List<ProductModel> productModels = [];

  String? addProductTypeDropdownValue;
  List<File> addProductImages = [];

  AdminBloc(this.adminRepository) : super(AdminInitial()) {
    on<AdminEvent>((event, emit) {
      // TODO: implement event handler
    });
    on<AddProductTypeDropdownChangeEvent>((event, emit) {
      addProductTypeDropdownValue = event.dropdownValue;
      emit(AdminLoaded());
    });
    on<AddProductSetImagesEvent>((event, emit) {
      addProductImages = event.images;
      emit(AdminLoaded());
    });

    on<AddProductEvent>((event, emit) async {
      final context = event.context;

      try {
        ApiResponse result = await adminRepository.sellProduct(
          context: context,
          category: addProductTypeDropdownValue ?? '',
          description: productDescriptionController.text,
          images: addProductImages,
          name: productNameController.text,
          price: double.tryParse(productPriceController.text) ?? 0.0,
          quantity: int.tryParse(productQuantityController.text) ?? 0,
        );
        if (result.data != null) {
          if (context.mounted) {
            Utils.showSnackBar(context, AppStrings.productAddedSuccessfully, backgroundColor: AppColors.success);
            productNameController.clear();
            productDescriptionController.clear();
            productPriceController.clear();
            productQuantityController.clear();

            addProductTypeDropdownValue = null;
            addProductImages = [];

            GetAllProductEvent(context);
            emit(AdminLoaded());
          }
        } else {
          emit(AdminError());
        }
      } catch (e) {
        emit(AdminError());
        if (context.mounted) {
          Utils.showSnackBar(context, e.toString());
        }
        debugPrint("AuthSignUpEvent, $e");
      }
    });

    on<GetAllProductEvent>((event, emit) async {
      final context = event.context;

      try {
        ApiResponse result = await adminRepository.getAllProducts(
          context: context,
        );
        if (result.data != null) {
          if (context.mounted) {
            productModels = [];
            final decodedResponse = jsonDecode(result.data);
            for (int i = 0; i < decodedResponse.length; i++) {
              productModels.add(ProductModel.fromJson(jsonEncode(jsonDecode(result.data)[i])));
            }
          }
          emit(AdminLoaded());
        } else {
          emit(AdminError());
        }
      } catch (e) {
        emit(AdminError());
        if (context.mounted) {
          Utils.showSnackBar(context, e.toString());
        }
        debugPrint("AuthSignUpEvent, $e");
      }
    });
    on<DeleteProductEvent>((event, emit) async {
      final context = event.context;

      try {
        ApiResponse result = await adminRepository.deleteProduct(context, event.model);
        if (result.data != null) {
          if (context.mounted) {
            productModels.removeWhere((element) => element.id == event.model.id);
          }
          emit(AdminLoaded());
        } else {
          emit(AdminError());
        }
      } catch (e) {
        emit(AdminError());
        if (context.mounted) {
          Utils.showSnackBar(context, e.toString());
        }
        debugPrint("AuthSignUpEvent, $e");
      }
    });
  }
}
