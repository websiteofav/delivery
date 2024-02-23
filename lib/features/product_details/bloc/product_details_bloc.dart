import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:deliver/features/admin/models/product_model.dart';
import 'package:deliver/features/auth/bloc/auth_bloc.dart';
import 'package:deliver/features/auth/models/user_model.dart';
import 'package:deliver/features/product_details/respository/product_details_repository.dart';
import 'package:deliver/utils/api_base_stream_response.dart';
import 'package:deliver/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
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
    on<AddToCart>((event, emit) async {
      final context = event.context;

      try {
        final result = await productDetailsRepository.addToCart(context: context, productModel: event.productModel);
        if (result.data != null) {
          if (context.mounted) {
            final authBloc = context.read<AuthBloc>();
            final UserModel? userModel = authBloc.userModel?.copyWith(cart: jsonDecode(result.data)["cart"]);
            context.read<AuthBloc>().add(SetUserModelEvent(userModel));
            emit(ProductDetailsLoaded());
          }
        } else {
          emit(ProductDetailsError());
        }
      } catch (e) {
        emit(ProductDetailsError());

        if (context.mounted) {
          Utils.showSnackBar(context, e.toString());
        }
        debugPrint("RateAProduct, $e");
      }
    });
    on<RemoveFromCart>((event, emit) async {
      final context = event.context;

      try {
        final result =
            await productDetailsRepository.removeFromCart(context: context, productModel: event.productModel);
        if (result.data != null) {
          if (context.mounted) {
            final authBloc = context.read<AuthBloc>();
            final UserModel? userModel = authBloc.userModel?.copyWith(cart: jsonDecode(result.data)["cart"]);
            context.read<AuthBloc>().add(SetUserModelEvent(userModel));
            emit(ProductDetailsLoaded());
          }
        } else {
          emit(ProductDetailsError());
        }
      } catch (e) {
        emit(ProductDetailsError());

        if (context.mounted) {
          Utils.showSnackBar(context, e.toString());
        }
        debugPrint("RateAProduct, $e");
      }
    });
  }
}

// "{"_id":"65cf75adaf6be68af5f5477e","name":"test1","email":"test1@gmail.com","password":"$2a$08$x8NGZsjzNyf8Mq8irMkpieUJB1I.eUCClU…"
