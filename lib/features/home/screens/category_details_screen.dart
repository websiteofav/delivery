import 'package:deliver/constants/app_strings.dart';
import 'package:deliver/constants/text_style.dart';
import 'package:deliver/features/admin/widgets/admin_app_bar_widget.dart';
import 'package:deliver/features/home/bloc/home_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CategoryDetailsScreens extends StatefulWidget {
  static const String routeName = "category_details";
  final String category;
  const CategoryDetailsScreens({super.key, required this.category});

  @override
  State<CategoryDetailsScreens> createState() => _CategoryDetailsScreensState();
}

class _CategoryDetailsScreensState extends State<CategoryDetailsScreens> {
  @override
  void initState() {
    context.read<HomeBloc>().add(FetchCategoryProductEvent(context, widget.category));
    super.initState();
  }

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(50),
        child: AdminScreenAppBarWidget(
          screenName: CategoryDetailsScreens.routeName,
          title: widget.category,
        ),
      ),
      body: Column(
        children: [
          const SizedBox(height: 12),
          Container(
            alignment: Alignment.topLeft,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Text(
              '${AppStrings.keepShoppingFor} ${widget.category}',
              style: semiBold500Style(context: context, fontSize: 18),
            ),
          ),
          const SizedBox(height: 20),
          BlocBuilder<HomeBloc, HomeState>(
            builder: (context, state) {
              final homeBloc = context.read<HomeBloc>();
              final categoryImages = homeBloc.categoryProducts;
              return SizedBox(
                height: 200,
                child: GridView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.only(left: 12),
                    itemCount: categoryImages.length,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 1, childAspectRatio: 1, mainAxisSpacing: 10),
                    itemBuilder: (context, index) {
                      final product = categoryImages[index];
                      return Column(
                        children: [
                          SizedBox(
                            height: 130,
                            width: MediaQuery.of(context).size.width * 0.5,
                            child: DecoratedBox(
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.black12),
                              ),
                              child: Image.network(
                                product.images[0],
                                fit: BoxFit.fitWidth,
                              ),
                            ),
                          ),
                          const SizedBox(height: 5),
                          Container(
                            padding: const EdgeInsets.only(left: 8),
                            alignment: Alignment.topLeft,
                            child: Text(product.name),
                          )
                        ],
                      );
                    }),
              );
            },
          ),
        ],
      ),
    );
  }
}
