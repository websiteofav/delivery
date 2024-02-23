// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'product_details_bloc.dart';

@immutable
sealed class ProductDetailsEvent {}

class RateAProduct extends ProductDetailsEvent {
  final BuildContext context;
  final double rating;
  final ProductModel productModel;
  RateAProduct({required this.context, required this.rating, required this.productModel});
}

class AddToCart extends ProductDetailsEvent {
  final BuildContext context;
  final ProductModel productModel;
  AddToCart({required this.context, required this.productModel});
}

class RemoveFromCart extends ProductDetailsEvent {
  final BuildContext context;
  final ProductModel productModel;
  RemoveFromCart({required this.context, required this.productModel});
}
