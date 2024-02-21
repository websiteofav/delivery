import 'package:deliver/constants/app_colors.dart';
import 'package:deliver/constants/app_strings.dart';
import 'package:deliver/features/admin/screen/add_product_screen.dart';
import 'package:deliver/features/admin/widgets/admin_app_bar_widget.dart';
import 'package:deliver/features/home/widgets/address_box.dart';
import 'package:deliver/features/home/widgets/home_screen_app_bar.dart';
import 'package:deliver/features/search/bloc/search_bloc.dart';
import 'package:deliver/features/search/widgets/searched_product.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SearchScreen extends StatefulWidget {
  static const String routeName = "search_screen";
  final String searchQuery;
  const SearchScreen({super.key, required this.searchQuery});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  @override
  void initState() {
    context.read<SearchBloc>().add(SearchProductsEvent(context: context, searchChar: widget.searchQuery));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: const PreferredSize(preferredSize: Size.fromHeight(70), child: HomeScreenAppBarWidget()),
        body: Column(
          children: [
            const AddressBox(),
            const SizedBox(height: 12),
            Expanded(
              child: BlocBuilder<SearchBloc, SearchState>(
                builder: (context, state) {
                  final searchBloc = context.read<SearchBloc>();

                  return ListView.separated(
                    itemCount: searchBloc.searchedProducts.length,
                    itemBuilder: (context, index) {
                      final product = searchBloc.searchedProducts[index];
                      return SearchedProduct(productModel: product);
                    },
                    separatorBuilder: (context, index) {
                      return const Padding(
                          padding: EdgeInsets.symmetric(vertical: 12),
                          child: Divider(
                            height: 2,
                            color: AppColors.black38,
                          ));
                    },
                  );
                  //Center(child: Text(widget.searchQuery));
                },
              ),
            ),
          ],
        ));
  }
}
