import 'package:deliver/constants/app_colors.dart';
import 'package:deliver/constants/app_strings.dart';
import 'package:deliver/features/account/widgets/product_item.dart';
import 'package:deliver/features/admin/bloc/admin_bloc.dart';
import 'package:deliver/features/admin/screen/add_product_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductScreen extends StatefulWidget {
  const ProductScreen({super.key});

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  @override
  void initState() {
    context.read<AdminBloc>().add(GetAllProductEvent(context));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
        floatingActionButton: FloatingActionButton(
          shape: CircleBorder(),
          child: Icon(Icons.add),
          onPressed: () {
            Navigator.pushNamed(context, AddProductScreen.routeName);
          },
          tooltip: AppStrings.addAProduct,
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
        body: RefreshIndicator(
          onRefresh: () async {
            context.read<AdminBloc>().add(GetAllProductEvent(context));
          },
          child: BlocBuilder<AdminBloc, AdminState>(
            builder: (context, state) {
              final adminBloc = context.read<AdminBloc>();
              return GridView.builder(
                  itemCount: adminBloc.productModels.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2, mainAxisExtent: 300, crossAxisSpacing: width * 0.05),
                  padding: EdgeInsets.zero,
                  itemBuilder: (context, index) {
                    final product = adminBloc.productModels[index];
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          height: 250,
                          width: width * 0.5,
                          decoration: BoxDecoration(
                            border: Border.all(color: AppColors.black12, width: 1.5),
                            borderRadius: BorderRadius.circular(6),
                            color: AppColors.white,
                          ),
                          child: Image.network(product.images[0], fit: BoxFit.fill),
                        ),
                        //    Image.network(product.images[1], height: 110, fit: Box,),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Flexible(
                              child: Text(product.name, overflow: TextOverflow.ellipsis),
                            ),
                            IconButton(
                                onPressed: () {
                                  adminBloc.add(DeleteProductEvent(context, product));
                                },
                                icon: const Icon(Icons.delete))
                          ],
                        ),
                      ],
                    );
                  });
            },
          ),
        ));
  }
}
