import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:deliver/features/account/widgets/product_item.dart';
import 'package:deliver/features/admin/models/product_model.dart';
import 'package:deliver/features/home/repository/home_repository.dart';
import 'package:deliver/utils/api_base_stream_response.dart';
import 'package:deliver/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeRepository homeRepository;
  int currentBottomBarPage = 0;
  List<ProductModel> categoryProducts = [];
  ProductModel? dealOfTheDay;
  HomeBloc(this.homeRepository) : super(HomeInitial()) {
    on<HomeEvent>((event, emit) {});
    on<ChangeBottonBarIndexEvent>((event, emit) {
      currentBottomBarPage = event.index;
      emit(HomeLoaded());
    });
    on<FetchCategoryProductEvent>((event, emit) async {
      final context = event.context;

      try {
        ApiResponse result = await homeRepository.fetchCategoryProducts(context: context, category: event.category);
        if (result.data != null) {
          if (context.mounted) {
            categoryProducts = [];
            final decodedResponse = jsonDecode(result.data);
            for (int i = 0; i < decodedResponse.length; i++) {
              categoryProducts.add(ProductModel.fromJson(jsonEncode(jsonDecode(result.data)[i])));
            }
          }
          emit(HomeLoaded());
        } else {
          emit(HomeError());
        }
      } catch (e) {
        emit(HomeError());
        if (context.mounted) {
          Utils.showSnackBar(context, e.toString());
        }
        debugPrint("AuthSignUpEvent, $e");
      }
    });
    on<GetDealOfTheDayEvent>((event, emit) async {
      final context = event.context;

      try {
        ApiResponse result = await homeRepository.getDealOfTheDay(context: context);
        if (result.data != null) {
          if (context.mounted) {
            dealOfTheDay = ProductModel.fromJson(result.data);
          }
          emit(HomeLoaded());
        } else {
          emit(HomeError());
        }
      } catch (e) {
        emit(HomeError());
        if (context.mounted) {
          Utils.showSnackBar(context, e.toString());
        }
        debugPrint("AuthSignUpEvent, $e");
      }
    });
  }
}
