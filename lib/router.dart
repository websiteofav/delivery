import 'package:deliver/features/account/screens/order_detaisl_screen.dart';
import 'package:deliver/features/address/screens/address_screen.dart';
import 'package:deliver/features/admin/screen/add_product_screen.dart';
import 'package:deliver/features/auth/screens/auth_screen.dart';
import 'package:deliver/features/home/screens/category_details_screen.dart';
import 'package:deliver/features/home/screens/home_screen.dart';
import 'package:deliver/features/product_details/screens/product_details_screen.dart';
import 'package:deliver/features/search/screens/search_screen.dart';
import 'package:deliver/widgets/bottom_bar.dart';
import 'package:deliver/widgets/route_error.dart';
import 'package:flutter/material.dart';

Route<dynamic> generateRoute(RouteSettings routeSettings) {
  switch (routeSettings.name) {
    case AuthScreen.routeName:
      return MaterialPageRoute(settings: routeSettings, builder: (_) => const AuthScreen());

    case HomeScreen.routeName:
      return MaterialPageRoute(settings: routeSettings, builder: (_) => const HomeScreen());
    case BottomBar.routeName:
      return MaterialPageRoute(settings: routeSettings, builder: (_) => const BottomBar());
    case AddProductScreen.routeName:
      return MaterialPageRoute(settings: routeSettings, builder: (_) => const AddProductScreen());
    case CategoryDetailsScreens.routeName:
      final Map<String, dynamic> arguments = routeSettings.arguments as Map<String, dynamic>;

      return MaterialPageRoute(
          settings: routeSettings,
          builder: (_) => CategoryDetailsScreens(
                category: arguments.containsKey('category') ? arguments['category'] : '',
              ));

    case SearchScreen.routeName:
      final Map<String, dynamic> arguments = routeSettings.arguments as Map<String, dynamic>;

      return MaterialPageRoute(
          settings: routeSettings,
          builder: (_) => SearchScreen(
                searchQuery: arguments.containsKey('searchQuery') ? arguments['searchQuery'] : '',
              ));
    case ProductDetailsScreen.routeName:
      final Map<String, dynamic> arguments = routeSettings.arguments as Map<String, dynamic>;

      return MaterialPageRoute(
          settings: routeSettings,
          builder: (_) => ProductDetailsScreen(
                productModel: arguments.containsKey('productModel') ? arguments['productModel'] : '',
              ));
    case AddressScreen.routeName:
      // final Map<String, dynamic> arguments = routeSettings.arguments as Map<String, dynamic>?? {};

      return MaterialPageRoute(settings: routeSettings, builder: (_) => AddressScreen());
    case OrderDetailsScreen.routeName:
      final Map<String, dynamic> arguments = routeSettings.arguments as Map<String, dynamic>;

      return MaterialPageRoute(
          settings: routeSettings,
          builder: (_) => OrderDetailsScreen(
                orderModel: arguments.containsKey('orderModel') ? arguments['orderModel'] : null,
              ));

    default:
      return MaterialPageRoute(settings: routeSettings, builder: (_) => const RouteError());
  }
}
