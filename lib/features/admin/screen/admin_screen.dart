import 'package:deliver/features/account/screens/account_screen.dart';
import 'package:deliver/features/account/widgets/account_screen_app_bar_widget.dart';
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
  List<Widget> pages = [const ProductScreen(), AccountScreen(), const Center(child: Text("Cart"))];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const PreferredSize(
        preferredSize: Size.fromHeight(50),
        child: AdminScreenAppBarWidget(),
      ),
      bottomNavigationBar: AdminBottomBar(),
      body: BlocBuilder<HomeBloc, HomeState>(
        builder: (context, state) {
          final homeBloc = context.read<HomeBloc>();
          final currentPage = homeBloc.currentBottomBarPage;
          return pages[currentPage];
        },
      ),
    );
  }
}
