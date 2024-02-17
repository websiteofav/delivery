part of 'home_bloc.dart';

@immutable
sealed class HomeEvent {}

class ChangeBottonBarIndexEvent extends HomeEvent {
  final int index;
  ChangeBottonBarIndexEvent(this.index);
}
