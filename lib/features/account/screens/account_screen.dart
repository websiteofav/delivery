import 'package:deliver/constants/app_colors.dart';
import 'package:deliver/constants/app_icons.dart';
import 'package:deliver/features/account/widgets/account_buttons.dart';
import 'package:deliver/features/account/widgets/app_bar_name_widget.dart';
import 'package:deliver/features/account/widgets/account_screen_app_bar_widget.dart';
import 'package:deliver/features/account/widgets/orders_widget.dart';
import 'package:flutter/material.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      appBar: PreferredSize(
        preferredSize:  Size.fromHeight(50),
        child: AccountScreenAppBarWidget(),
      ),
      body: Column(children: [
        AppBarNameWidget(),
        SizedBox(height: 12),
        AccountButtons(),
        SizedBox(height: 20),
        OrdersWidget(),
      ]),
    );
  }
}
