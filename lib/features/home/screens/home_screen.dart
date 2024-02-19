import 'package:deliver/features/auth/bloc/auth_bloc.dart';
import 'package:deliver/features/home/widgets/address_box.dart';
import 'package:deliver/features/home/widgets/carousel_image.dart';
import 'package:deliver/features/home/widgets/deal_of_the_day.dart';
import 'package:deliver/features/home/widgets/home_screen_app_bar.dart';
import 'package:deliver/features/home/widgets/top_categories.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreen extends StatelessWidget {
  static const String routeName = "home_screen";
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authBloc = context.read<AuthBloc>();
    return const Scaffold(
      appBar: PreferredSize(preferredSize: Size.fromHeight(70), child: HomeScreenAppBarWidget()),
      body: SingleChildScrollView(
        child: Column(
          children: [
            AddressBox(),
            SizedBox(height: 12),
            TopCategories(),
            SizedBox(height: 12),
            CarouselImage(),
            SizedBox(height: 12),
            DealOfTheDay(),
          ],
        ),
      ),
    );
  }
}
