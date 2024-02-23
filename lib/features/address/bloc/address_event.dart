// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'address_bloc.dart';

@immutable
sealed class AddressEvent {}

class AddAddressEvent extends AddressEvent {
  final BuildContext context;
  AddAddressEvent({
    required this.context,
  });
}

class PlaceOrderEvent extends AddressEvent {
  final BuildContext context;
  final double totalPrice;
  PlaceOrderEvent({
    required this.context,
    required this.totalPrice
  });
}
