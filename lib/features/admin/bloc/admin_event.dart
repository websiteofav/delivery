part of 'admin_bloc.dart';

@immutable
sealed class AdminEvent {}

class AddProductTypeDropdownChangeEvent extends AdminEvent {
  final String? dropdownValue;
  AddProductTypeDropdownChangeEvent(this.dropdownValue);
}

class AddProductSetImagesEvent extends AdminEvent {
  final List<File> images;
  AddProductSetImagesEvent(this.images);
}

class AddProductEvent extends AdminEvent {
  final BuildContext context;
  AddProductEvent(this.context);
}

class GetAllProductEvent extends AdminEvent {
  final BuildContext context;
  GetAllProductEvent(this.context);
}

class DeleteProductEvent extends AdminEvent {
  final BuildContext context;
  final ProductModel model;
  DeleteProductEvent(this.context, this.model);
}
