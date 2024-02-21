part of 'home_bloc.dart';

@immutable
sealed class HomeEvent {}

class ChangeBottonBarIndexEvent extends HomeEvent {
  final int index;
  ChangeBottonBarIndexEvent(this.index);
}

class FetchCategoryProductEvent extends HomeEvent {
  final BuildContext context;
  final String category;
  FetchCategoryProductEvent(this.context, this.category);
}

class GetDealOfTheDayEvent extends HomeEvent {
  final BuildContext context;
  GetDealOfTheDayEvent(this.context);
}
