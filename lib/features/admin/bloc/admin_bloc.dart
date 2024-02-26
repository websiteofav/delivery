import 'dart:convert';
import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:deliver/constants/app_colors.dart';
import 'package:deliver/constants/app_strings.dart';
import 'package:deliver/features/account/models/order.dart';
import 'package:deliver/features/admin/models/product_model.dart';
import 'package:deliver/features/admin/models/sales_model.dart';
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
  List<OrderModel> allOrders = [];
  int currentBottomBarPage = 0;
  int currentOrderStatus = 0;

  String? addProductTypeDropdownValue;
  List<File> addProductImages = [];
  List<SalesModel> sales = [];
  double totalEarnings = 0;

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
    on<GetAllOrdersEvent>((event, emit) async {
      final context = event.context;

      try {
        ApiResponse result = await adminRepository.getAllOrders(context);
        if (result.data != null) {
          allOrders = [];
          final decoded = jsonDecode(result.data);
          if (context.mounted) {
            for (int i = 0; i < decoded.length; i++) {
              allOrders.add(OrderModel.fromJson(jsonEncode(jsonDecode(result.data)[i])));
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
    on<SetBottomBarPageEvent>((event, emit) async {
      currentBottomBarPage = event.bottomPage;
      emit(AdminLoaded());
    });
    on<ChangeOrderStatusEvent>((event, emit) async {
      final context = event.context;

      try {
        ApiResponse result = await adminRepository.changeOrderStatus(context, event.orderModel);
        if (result.data != null) {
          int orderIndex = -1;
          OrderModel? orderChanged;
          for (int i = 0; i < allOrders.length; i++) {
            final order = allOrders[i];
            if (order.id == event.orderModel.id) {
              orderIndex = i;
              orderChanged = order;

              break;
            }
          }
          if (orderIndex > -1 && orderChanged != null) {
            final OrderModel orderModel = OrderModel(
                address: orderChanged.address,
                id: orderChanged.id,
                orderedAt: orderChanged.orderedAt,
                products: orderChanged.products,
                quantity: orderChanged.quantity,
                status: orderChanged.status + 1,
                totalPrice: orderChanged.totalPrice,
                userId: orderChanged.userId);
            allOrders.removeAt(orderIndex);
            allOrders.insertAll(orderIndex, [orderModel]);
            currentOrderStatus = orderChanged.status + 1;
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
    on<GetEarningsEvent>((event, emit) async {
      final context = event.context;

      try {
        ApiResponse result = await adminRepository.getAnalytics(context);
        if (result.data != null) {
          final decoded = jsonDecode(result.data);
          totalEarnings = decoded['totalEarnings'].toDouble();
          sales = [
            SalesModel(
              "Mobiles",
              decoded['mobiles'].toDouble(),
            ),
            SalesModel(
              "Essentials",
              decoded['essentials'].toDouble(),
            ),
            SalesModel(
              "Appliances",
              decoded['appliances'].toDouble(),
            ),
            SalesModel(
              "Books",
              decoded['books'].toDouble(),
            ),
            SalesModel(
              "Fashion",
              decoded['fashion'].toDouble(),
            ),
          ];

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
