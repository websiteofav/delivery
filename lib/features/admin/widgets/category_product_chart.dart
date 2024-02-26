// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:fl_chart/fl_chart.dart' as charts;
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import 'package:deliver/features/admin/models/sales_model.dart';

class CategoryProductsChart extends StatelessWidget {
  final List<SalesModel> salesDataList;
  const CategoryProductsChart({Key? key, required this.salesDataList}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    List<BarChartGroupData> barChartDataList = salesDataList
        .asMap()
        .map((index, salesData) {
          return MapEntry(
            index,
            BarChartGroupData(
              x: index,
              barsSpace: 4,
              barRods: [
                BarChartRodData(
                  toY: salesData.earning,
                  color: Colors.blue,
                  width: 20,
                ),
              ],
            ),
          );
        })
        .values
        .toList();
    return SizedBox(
        height: 250,
        child: charts.BarChart(
          BarChartData(
            barGroups: barChartDataList,
            barTouchData: BarTouchData(
              touchTooltipData: BarTouchTooltipData(
                tooltipBgColor: Colors.blueGrey.withOpacity(0.8),
                getTooltipItem: (group, groupIndex, rod, rodIndex) {
                  return BarTooltipItem(
                    group.x.toString(),
                    TextStyle(),
                    // Customize your tooltip here
                  );
                },
              ),
            ),
          ),
        ));
  }
}
