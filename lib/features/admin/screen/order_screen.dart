import 'package:deliver/features/account/screens/order_detaisl_screen.dart';
import 'package:deliver/features/account/widgets/product_item.dart';
import 'package:deliver/features/admin/bloc/admin_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  @override
  void initState() {
    context.read<AdminBloc>().add(GetAllOrdersEvent(context));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AdminBloc, AdminState>(
      builder: (context, state) {
        final adminBloc = context.read<AdminBloc>();
        return GridView.builder(
          itemCount: adminBloc.allOrders.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
          ),
          itemBuilder: (context, index) {
            final order = adminBloc.allOrders[index];
            return GestureDetector(
              onTap: () {
                Navigator.pushNamed(context, OrderDetailsScreen.routeName, arguments: {"orderModel": order});
              },
              child: SizedBox(
                height: 150,
                child: ProductItem(image: order.products[0].images[0]),
              ),
            );
          },
        );
      },
    );
  }
}
