import 'package:deliver/constants/app_colors.dart';
import 'package:deliver/features/account/screens/account_screen.dart';
import 'package:deliver/features/admin/screen/product_screen.dart';
import 'package:deliver/features/home/bloc/home_bloc.dart';
import 'package:deliver/features/home/screens/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:badges/badges.dart' as badges;

class AdminBottomBar extends StatefulWidget {
  static const String routeName = '/bottom_bar';
  const AdminBottomBar({super.key});

  @override
  State<AdminBottomBar> createState() => _AdminBottomBarState();
}

class _AdminBottomBarState extends State<AdminBottomBar> {
  double bottomBarWidth = 42;
  double bottomBarBorderWidth = 5;
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return  BlocBuilder<HomeBloc, HomeState>(
        builder: (context, state) {
          final homeBloc = context.read<HomeBloc>();
          final currentPage = homeBloc.currentBottomBarPage;
          return BottomNavigationBar(
            currentIndex: currentPage,
            selectedItemColor: AppColors.selectedNavBarColor,
            unselectedItemColor: AppColors.unselectedNavBarColor,
            backgroundColor: AppColors.backgroundColor,
            iconSize: 28,
            onTap: (index) {
              homeBloc.add(ChangeBottonBarIndexEvent(index));
            },
            items: [
              BottomNavigationBarItem(
                  icon: Container(
                    width: bottomBarWidth,
                    decoration: BoxDecoration(
                      border: Border(
                        top: BorderSide(
                            color: currentPage == 0 ? AppColors.selectedNavBarColor : AppColors.backgroundColor,
                            width: bottomBarBorderWidth),
                      ),
                    ),
                    child: const Icon(Icons.home_outlined),
                  ),
                  label: ''),
              BottomNavigationBarItem(
                  icon: Container(
                    width: bottomBarWidth,
                    decoration: BoxDecoration(
                      border: Border(
                        top: BorderSide(
                            color: currentPage == 1 ? AppColors.selectedNavBarColor : AppColors.backgroundColor,
                            width: bottomBarBorderWidth),
                      ),
                    ),
                    child: const Icon(Icons.analytics_outlined),
                  ),
                  label: ''),
              BottomNavigationBarItem(
                  icon: Container(
                    width: bottomBarWidth,
                    decoration: BoxDecoration(
                      border: Border(
                        top: BorderSide(
                            color: currentPage == 2 ? AppColors.selectedNavBarColor : AppColors.backgroundColor,
                            width: bottomBarBorderWidth),
                      ),
                    ),
                    child: const Icon(Icons.all_inbox_outlined),
                  ),
                  label: ''),
            ],
          );
        },
    );
  }

  List<Widget> pages = [const ProductScreen(), AccountScreen(), const Center(child: Text("Cart"))];
}
