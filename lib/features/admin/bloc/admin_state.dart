part of 'admin_bloc.dart';

@immutable
sealed class AdminState {}

final class AdminInitial extends AdminState {}

 class AdminLoaded extends AdminState {}

  class AdminError extends AdminState {}


