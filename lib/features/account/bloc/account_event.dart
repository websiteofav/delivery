// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'account_bloc.dart';

@immutable
sealed class AccountEvent {}

class GetOrders extends AccountEvent {
  final BuildContext context;
  GetOrders({required this.context});
}

class LogoutEvent extends AccountEvent {
  final BuildContext context;
  LogoutEvent({required this.context});
}
