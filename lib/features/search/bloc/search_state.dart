part of 'search_bloc.dart';

@immutable
sealed class SearchState {}

final class SearchInitial extends SearchState {}

class SearchLoaded extends SearchState {}

class SearchError extends SearchState {}
