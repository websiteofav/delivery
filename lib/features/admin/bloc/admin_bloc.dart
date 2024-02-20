import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:deliver/constants/app_strings.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';

part 'admin_event.dart';
part 'admin_state.dart';

class AdminBloc extends Bloc<AdminEvent, AdminState> {
  final TextEditingController productNameController = TextEditingController();
  final TextEditingController productDescriptionController = TextEditingController();
  final TextEditingController productPriceController = TextEditingController();
  final TextEditingController productQuantityController = TextEditingController();
  String? addProductTypeDropdownValue;
  List<File> addProductImages = [];

  AdminBloc() : super(AdminInitial()) {
    on<AdminEvent>((event, emit) {
      // TODO: implement event handler
    });
    on<AddProductTypeDropdownChangeEvent>((event, emit) {
      addProductTypeDropdownValue = event.dropdownValue;
      emit(AdminLoaded());
    });
    on<AddProductSetImagesEvent>((event, emit) {
      addProductImages = event.images;
      emit(AdminLoaded());
    });
  }
}
