import 'package:deliver/constants/app_colors.dart';
import 'package:deliver/constants/app_strings.dart';
import 'package:deliver/constants/text_style.dart';
import 'package:deliver/features/account/bloc/account_bloc.dart';
import 'package:deliver/features/account/screens/order_detaisl_screen.dart';
import 'package:deliver/features/account/widgets/product_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OrdersWidget extends StatefulWidget {
  const OrdersWidget({super.key});

  @override
  State<OrdersWidget> createState() => _OrdersWidgetState();
}

class _OrdersWidgetState extends State<OrdersWidget> {
  @override
  void initState() {
    context.read<AccountBloc>().add(GetOrders(context: context));
    super.initState();
  }

  Widget build(BuildContext context) {
    return BlocBuilder<AccountBloc, AccountState>(
      builder: (context, state) {
        final accountBloc = context.read<AccountBloc>();

        final orders = accountBloc.orderedProducts;
        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(AppStrings.yourOrders,
                      style: semiBold600Style(context: context, fontColor: AppColors.black, fontSize: 18)),
                  Row(
                    children: [
                      Text(AppStrings.seeAll,
                          style: semiBold600Style(context: context, fontColor: AppColors.secondaryColor, fontSize: 14)),
                      const Icon(
                        Icons.arrow_forward_ios_outlined,
                        color: AppColors.secondaryColor,
                        size: 14,
                      )
                    ],
                  )
                ],
              ),
            ),
            Container(
                height: 200,
                // padding: EdgeInsets,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: orders.length,
                  itemBuilder: ((context, index) {
                    final order = orders[index];
                    return GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(context, OrderDetailsScreen.routeName, arguments: {"orderModel": order});
                      },
                      child: ProductItem(
                        image: order.products[0].images[0],
                      ),
                    );
                  }),
                ))
          ],
        );
      },
    );
  }
}
