part of 'search_bloc.dart';

@immutable
sealed class SearchEvent {}

class SearchProductsEvent extends SearchEvent {
  final BuildContext context;
  final String searchChar;

  SearchProductsEvent({required this.context, required this.searchChar});
  
}
