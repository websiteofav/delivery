import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:deliver/features/admin/models/product_model.dart';
import 'package:deliver/features/search/repository/search_repository.dart';
import 'package:deliver/utils/api_base_stream_response.dart';
import 'package:deliver/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';

part 'search_event.dart';
part 'search_state.dart';

class SearchBloc extends Bloc<SearchEvent, SearchState> {
  final SearchRepository searchRepository;
  List<ProductModel> searchedProducts = [];
  SearchBloc(this.searchRepository) : super(SearchInitial()) {
    on<SearchEvent>((event, emit) {
      // TODO: implement event handler
    });
    on<SearchProductsEvent>((event, emit) async {
      final context = event.context;

      try {
        ApiResponse result = await searchRepository.searchProducts(context: context, searchChars: event.searchChar);
        if (result.data != null) {
          if (context.mounted) {
            searchedProducts = [];
            final decodedResponse = jsonDecode(result.data);
            for (int i = 0; i < decodedResponse.length; i++) {
              searchedProducts.add(ProductModel.fromJson(jsonEncode(jsonDecode(result.data)[i])));
            }
          }
          emit(SearchLoaded());
        } else {
          emit(SearchError());
        }
      } catch (e) {
        emit(SearchError());
        if (context.mounted) {
          Utils.showSnackBar(context, e.toString());
        }
        debugPrint("AuthSignUpEvent, $e");
      }
    });
  }
}
