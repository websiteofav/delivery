import 'package:deliver/constants/app_strings.dart';
import 'package:deliver/constants/text_style.dart';
import 'package:deliver/features/admin/bloc/admin_bloc.dart';
import 'package:deliver/features/admin/widgets/category_product_chart.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AnalyticsScreen extends StatefulWidget {
  const AnalyticsScreen({super.key});

  @override
  State<AnalyticsScreen> createState() => _AnalyticsScreenState();
}

class _AnalyticsScreenState extends State<AnalyticsScreen> {
  @override
  void initState() {
    context.read<AdminBloc>().add(GetEarningsEvent(context: context));
    super.initState();
  }

  Widget build(BuildContext context) {
    return BlocBuilder<AdminBloc, AdminState>(
      builder: (context, state) {
        final adminBlox = context.read<AdminBloc>();
        final totalEarings = adminBlox.totalEarnings;
        final categoryEarnings = adminBlox.sales;
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${AppStrings.rupeeSymbol}$totalEarings',
                style: boldStyle(context: context, fontSize: 20),
              ),
              const SizedBox(
                height: 40,
              ),
              CategoryProductsChart(
                salesDataList: categoryEarnings,
              )
            ],
          ),
        );
      },
    );
  }
}
