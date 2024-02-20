part of 'admin_bloc.dart';

@immutable
sealed class AdminEvent {}

class AddProductTypeDropdownChangeEvent extends AdminEvent{
  final String? dropdownValue;
  AddProductTypeDropdownChangeEvent(this.dropdownValue);
}

class AddProductSetImagesEvent extends AdminEvent{
  final List<File> images;
  AddProductSetImagesEvent(this.images);
}
