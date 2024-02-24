import 'package:deliver/constants/app_colors.dart';
import 'package:deliver/constants/app_strings.dart';
import 'package:deliver/features/account/bloc/account_bloc.dart';
import 'package:deliver/features/account/respository/account_repository.dart';
import 'package:deliver/features/address/bloc/address_bloc.dart';
import 'package:deliver/features/address/repository/address_repository.dart';
import 'package:deliver/features/admin/bloc/admin_bloc.dart';
import 'package:deliver/features/admin/repository/admin_repository.dart';
import 'package:deliver/features/admin/screen/admin_screen.dart';
import 'package:deliver/features/auth/bloc/auth_bloc.dart';
import 'package:deliver/features/auth/repository/auth_repository.dart';
import 'package:deliver/features/auth/screens/auth_screen.dart';
import 'package:deliver/features/home/bloc/home_bloc.dart';
import 'package:deliver/features/home/repository/home_repository.dart';
import 'package:deliver/features/home/screens/home_screen.dart';
import 'package:deliver/features/product_details/bloc/product_details_bloc.dart';
import 'package:deliver/features/product_details/respository/product_details_repository.dart';
import 'package:deliver/features/search/bloc/search_bloc.dart';
import 'package:deliver/features/search/repository/search_repository.dart';
import 'package:deliver/router.dart';
import 'package:deliver/utils/api_base_stream_helper.dart';
import 'package:deliver/widgets/bottom_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(MultiBlocProvider(providers: [
    BlocProvider<AuthBloc>(
        create: (BuildContext context) => AuthBloc(
              AuthRepository(
                ApiStreamBaseHelper(),
              ),
            )),
    BlocProvider<HomeBloc>(create: (BuildContext context) => HomeBloc(HomeRepository(ApiStreamBaseHelper()))),
    BlocProvider<AdminBloc>(create: (BuildContext context) => AdminBloc(AdminRepository(ApiStreamBaseHelper()))),
    BlocProvider<SearchBloc>(create: (BuildContext context) => SearchBloc(SearchRepository(ApiStreamBaseHelper()))),
    BlocProvider<ProductDetailsBloc>(
        create: (BuildContext context) => ProductDetailsBloc(ProductDetailsRepository(ApiStreamBaseHelper()))),
    BlocProvider<AddressBloc>(create: (BuildContext context) => AddressBloc(AddressRepository(ApiStreamBaseHelper()))),
    BlocProvider<AccountBloc>(create: (BuildContext context) => AccountBloc(AccountRepository(ApiStreamBaseHelper()))),
  ], child: const MyApp()));
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late AuthBloc authBloc;
  @override
  void initState() {
    authBloc = context.read<AuthBloc>();
    authBloc.add(AuthGetUserDataEvent(context));
    super.initState();
  }

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Deliver',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.backgroundColor,
        appBarTheme: const AppBarTheme(elevation: 0, iconTheme: IconThemeData(color: AppColors.black)),
        colorScheme: const ColorScheme.light(primary: AppColors.secondaryColor),
        useMaterial3: true,
      ),
      onGenerateRoute: ((settings) => generateRoute(settings)),
      home: BlocBuilder<AuthBloc, AuthState>(
        builder: (context, state) {
          final authBloc = context.read<AuthBloc>();
          final userModel = authBloc.userModel;

          return userModel == null
              ? const AuthScreen()
              : userModel.type == AppStrings.user
                  ? const BottomBar()
                  : AdminScreen();
        },
      ),
    );
  }
}
