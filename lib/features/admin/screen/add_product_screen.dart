import 'package:carousel_slider/carousel_slider.dart';
import 'package:deliver/constants/app_colors.dart';
import 'package:deliver/constants/app_icons.dart';
import 'package:deliver/constants/app_strings.dart';
import 'package:deliver/constants/text_style.dart';
import 'package:deliver/features/admin/bloc/admin_bloc.dart';
import 'package:deliver/features/admin/widgets/admin_app_bar_widget.dart';
import 'package:deliver/utils/utils.dart';
import 'package:deliver/widgets/custom_button.dart';
import 'package:deliver/widgets/custom_textfield.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddProductScreen extends StatelessWidget {
  static const String routeName = "add_product";
  const AddProductScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final adminBloc = context.read<AdminBloc>();
    return Scaffold(
      appBar: const PreferredSize(
        preferredSize: Size.fromHeight(50),
        child: AdminScreenAppBarWidget(
          screenName: AddProductScreen.routeName,
          title: AppStrings.addAProduct,
        ),
      ),
      body: SingleChildScrollView(
          child: Form(
              key: adminBloc.addProductFormKey,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Column(
                  children: [
                    const SizedBox(height: 20),
                    BlocBuilder<AdminBloc, AdminState>(
                      builder: (context, state) {
                        final adminBloc = context.read<AdminBloc>();
                        final productImages = adminBloc.addProductImages;
                        return productImages.isEmpty
                            ? InkWell(
                                onTap: () async {
                                  final images = await Utils.pickImages();
                                  adminBloc.add(AddProductSetImagesEvent(images));
                                },
                                child: DottedBorder(
                                    borderType: BorderType.RRect,
                                    radius: const Radius.circular(12),
                                    dashPattern: const [10, 4],
                                    strokeCap: StrokeCap.round,
                                    child: Container(
                                      width: double.infinity,
                                      height: 150,
                                      decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
                                      child: Column(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          const Icon(Icons.folder_open_outlined, size: 40),
                                          const SizedBox(height: 15),
                                          Text(AppStrings.selectProductImages,
                                              style: semiBold400Style(
                                                  context: context,
                                                  fontColor: AppColors.black.withOpacity(0.5),
                                                  fontSize: 14)),
                                        ],
                                      ),
                                    )),
                              )
                            : Stack(
                                children: [
                                  CarouselSlider(
                                      items: productImages.map((i) {
                                        return Builder(
                                            builder: (context) => Image.file(
                                                  i,
                                                  fit: BoxFit.cover,
                                                  height: 200,
                                                  width: double.infinity,
                                                ));
                                      }).toList(),
                                      options: CarouselOptions(
                                          viewportFraction: 1,
                                          height: 200,
                                          autoPlay: true,
                                          autoPlayInterval: const Duration(seconds: 4))),
                                  Positioned(
                                      right: 0,
                                      child: GestureDetector(
                                          onTap: () {
                                            adminBloc.add(AddProductSetImagesEvent([]));
                                          },
                                          child: Container(color: AppColors.white, child: Icon(Icons.close_outlined))))
                                ],
                              );
                      },
                    ),
                    const SizedBox(height: 20),
                    CustomTextField(
                      borderSide: const BorderSide(color: AppColors.black),
                      controller: adminBloc.productNameController,
                      backgroundColor: AppColors.white,
                      hintText: AppStrings.productName,
                      validator: (value) {
                        if ((value?.isEmpty ?? true)) {
                          return AppStrings.required;
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 20),
                    CustomTextField(
                      maxLength: 7,
                      borderSide: const BorderSide(color: AppColors.black),
                      controller: adminBloc.productDescriptionController,
                      backgroundColor: AppColors.white,
                      hintText: AppStrings.productDescription,
                      validator: (value) {
                        if ((value?.isEmpty ?? true)) {
                          return AppStrings.required;
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 20),
                    CustomTextField(
                      borderSide: const BorderSide(color: AppColors.black),
                      controller: adminBloc.productPriceController,
                      backgroundColor: AppColors.white,
                      hintText: AppStrings.productPrice,
                      validator: (value) {
                        if ((value?.isEmpty ?? true) || !Utils.isNumeric(value)) {
                          return AppStrings.required;
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 20),
                    CustomTextField(
                      borderSide: const BorderSide(color: AppColors.black),
                      controller: adminBloc.productQuantityController,
                      backgroundColor: AppColors.white,
                      hintText: AppStrings.productQuantity,
                      validator: (value) {
                        if ((value?.isEmpty ?? true) || !Utils.isNumeric(value)) {
                          return AppStrings.required;
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 20),
                    BlocBuilder<AdminBloc, AdminState>(
                      builder: (context, state) {
                        final adminBloc = context.read<AdminBloc>();

                        return SizedBox(
                          width: double.infinity,
                          child: DropdownButtonFormField(
                            validator: (value) {
                              if (value == null) {
                                return AppStrings.required;
                              }
                              return null;
                            },
                            hint: Text(AppStrings.productType,
                                style: semiBold500Style(
                                    context: context, fontColor: AppColors.black.withOpacity(0.6), fontSize: 12)),
                            onChanged: (value) {
                              adminBloc.add(AddProductTypeDropdownChangeEvent(value));
                            },
                            icon: const Icon(Icons.keyboard_arrow_down),
                            value: adminBloc.addProductTypeDropdownValue,
                            items: AppStrings.productCategories.map((e) {
                              return DropdownMenuItem(
                                value: e,
                                child: Text(e,
                                    style:
                                        semiBold500Style(context: context, fontColor: AppColors.black, fontSize: 12)),
                              );
                            }).toList(),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 20),
                    CustomButton(
                      text: AppStrings.sell,
                      textStyle: semiBold500Style(context: context, fontColor: AppColors.black, fontSize: 20),
                      onPressed: () {
                        if (adminBloc.addProductFormKey.currentState?.validate() ?? false) {
                          if (adminBloc.addProductImages.isEmpty) {
                            Utils.showSnackBar(context, AppStrings.uploadAtleast);
                            return;
                          }
                          adminBloc.add(AddProductEvent(context));
                        }
                      },
                      height: 50,
                      borderRadius: BorderRadius.circular(32),
                      color: AppColors.secondaryColor,
                      borderColor: AppColors.secondaryColor,
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ))),
    );
  }
}
