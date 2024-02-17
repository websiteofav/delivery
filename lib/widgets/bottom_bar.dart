import 'package:deliver/constants/app_colors.dart';
import 'package:deliver/features/account/screens/account_screen.dart';
import 'package:deliver/features/home/bloc/home_bloc.dart';
import 'package:deliver/features/home/screens/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:badges/badges.dart' as badges;

class BottomBar extends StatefulWidget {
  static const String routeName = '/bottom_bar';
  const BottomBar({super.key});

  @override
  State<BottomBar> createState() => _BottomBarState();
}

class _BottomBarState extends State<BottomBar> {
  double bottomBarWidth = 42;
  double bottomBarBorderWidth = 5;
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BlocBuilder<HomeBloc, HomeState>(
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
                    child: const Icon(Icons.person_outline_outlined),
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
                    child: const badges.Badge(
                        badgeContent: Text("2"),
                        badgeStyle: badges.BadgeStyle(
                          //  shape: badges.BadgeShape.square,
                          badgeColor: AppColors.white,
                          // padding: EdgeInsets.all(5),
                          // borderRadius: BorderRadius.circular(4),
                          // borderSide: BorderSide(color: Colors.white, width: 2),
                          // borderGradient: badges.BadgeGradient.linear(
                          //     colors: [Colors.red, Colors.black]),
                          // badgeGradient: badges.BadgeGradient.linear(
                          //     colors: [Colors.blue, Colors.yellow],
                          //     begin: Alignment.topCenter,
                          //     end: Alignment.bottomCenter,
                        ),
                        child: Icon(Icons.shopping_cart_outlined)),
                  ),
                  label: '')
            ],
          );
        },
      ),
      body: BlocBuilder<HomeBloc, HomeState>(
        builder: (context, state) {
          final homeBloc = context.read<HomeBloc>();
          final currentPage = homeBloc.currentBottomBarPage;
          return pages[currentPage];
        },
      ),
    );
  }

  List<Widget> pages = [const HomeScreen(), AccountScreen(), const Center(child: Text("Cart"))];
}
