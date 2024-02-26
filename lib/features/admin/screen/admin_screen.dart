import 'package:deliver/features/account/screens/account_screen.dart';
import 'package:deliver/features/account/widgets/account_screen_app_bar_widget.dart';
import 'package:deliver/features/admin/bloc/admin_bloc.dart';
import 'package:deliver/features/admin/screen/analytics_screen.dart';
import 'package:deliver/features/admin/screen/order_screen.dart';
import 'package:deliver/features/admin/screen/product_screen.dart';
import 'package:deliver/features/admin/widgets/admin_app_bar_widget.dart';
import 'package:deliver/features/admin/widgets/admin_bottom_bar_widget.dart';
import 'package:deliver/features/home/bloc/home_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AdminScreen extends StatefulWidget {
  static const String routeName = "admin_screen";
  const AdminScreen({super.key});

  @override
  State<AdminScreen> createState() => _AdminScreenState();
}

class _AdminScreenState extends State<AdminScreen> {
  List<Widget> pages = const [ProductScreen(), AnalyticsScreen(), OrdersScreen()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const PreferredSize(
        preferredSize: Size.fromHeight(50),
        child: AdminScreenAppBarWidget(),
      ),
      bottomNavigationBar: const AdminBottomBar(),
      body: BlocBuilder<AdminBloc, AdminState>(
        builder: (context, state) {
          final adminBloc = context.read<AdminBloc>();
          final currentPage = adminBloc.currentBottomBarPage;
          return pages[currentPage];
        },
      ),
    );
  }
}
