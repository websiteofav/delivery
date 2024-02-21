import 'package:bloc/bloc.dart';
import 'package:deliver/features/admin/models/product_model.dart';
import 'package:deliver/features/product_details/respository/product_details_repository.dart';
import 'package:deliver/utils/api_base_stream_response.dart';
import 'package:deliver/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';

part 'product_details_event.dart';
part 'product_details_state.dart';

class ProductDetailsBloc extends Bloc<ProductDetailsEvent, ProductDetailsState> {
  final ProductDetailsRepository productDetailsRepository;
  ProductDetailsBloc(this.productDetailsRepository) : super(ProductDetailsInitial()) {
    on<ProductDetailsEvent>((event, emit) {
      // TODO: implement event handler
    });
    on<RateAProduct>((event, emit) async {
      final context = event.context;

      try {
        await productDetailsRepository.rateAProduct(
            context: context, rating: event.rating, productModel: event.productModel);
        // if (result.data != null) {
        // } else {}
      } catch (e) {
        if (context.mounted) {
          Utils.showSnackBar(context, e.toString());
        }
        debugPrint("RateAProduct, $e");
      }
    });
  }
}
