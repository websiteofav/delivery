import 'package:deliver/constants/app_colors.dart';
import 'package:deliver/constants/app_strings.dart';
import 'package:deliver/constants/text_style.dart';
import 'package:deliver/features/account/models/order.dart';
import 'package:deliver/features/home/widgets/home_screen_app_bar.dart';
import 'package:deliver/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class OrderDetailsScreen extends StatelessWidget {
  static const String routeName = "order-details";

  final OrderModel orderModel;
  const OrderDetailsScreen({super.key, required this.orderModel});

  @override
  Widget build(BuildContext context) {
    final orderedAt = Utils.convertFromMilliSecondSinceEpoch(orderModel.orderedAt);
    return Scaffold(
      appBar: const PreferredSize(
        preferredSize: Size.fromHeight(70),
        child: HomeScreenAppBarWidget(),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              Text(
                AppStrings.viewOrderDetails,
                style: semiBold600Style(context: context, fontSize: 20),
              ),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(border: Border.all(color: AppColors.black12)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('${AppStrings.orderDate}:   $orderedAt'),
                    const SizedBox(height: 4),
                    Text('${AppStrings.orderId}:       ${orderModel.id}'),
                    Text('${AppStrings.orderTotal}:  ${AppStrings.rupeeSymbol} ${orderModel.totalPrice}'),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Text(
                AppStrings.purchaseDetails,
                style: semiBold600Style(context: context, fontSize: 20),
              ),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(border: Border.all(color: AppColors.black12)),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (int i = 0; i < orderModel.products.length; i++) ...[
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Image.network(
                            orderModel.products[i].images[0],
                            height: 150,
                            width: 120,
                            fit: BoxFit.cover,
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  orderModel.products[i].name,
                                  style: boldStyle(context: context, fontSize: 18),
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: 2,
                                ),
                                Text(
                                  "${AppStrings.productQuantity}: ${orderModel.quantity[i].toString()}",
                                  style: semiBold400Style(context: context, fontSize: 14),
                                )
                              ],
                            ),
                          )
                        ],
                      )
                    ]
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Text(
                AppStrings.tracking,
                style: semiBold600Style(context: context, fontSize: 20),
              ),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.black12),
                ),
                child: Stepper(
                    currentStep: orderModel.status,
                    controlsBuilder: (context, details) {
                      return const SizedBox();
                    },
                    physics: const NeverScrollableScrollPhysics(),
                    steps: [
                      Step(
                          title: const Text(AppStrings.pending),
                          content: const Text(AppStrings.orderYetToBeDelivered),
                          isActive: orderModel.status > 0,
                          state: orderModel.status > 0 ? StepState.complete : StepState.indexed),
                      Step(
                        title: const Text(AppStrings.completed),
                        content: const Text(AppStrings.completedContext),
                        isActive: orderModel.status > 1,
                        state: orderModel.status > 1 ? StepState.complete : StepState.indexed,
                      ),
                      Step(
                        title: const Text(AppStrings.received),
                        content: const Text(AppStrings.receivedContext),
                        isActive: orderModel.status > 2,
                        state: orderModel.status > 2 ? StepState.complete : StepState.indexed,
                      ),
                      Step(
                        title: const Text(AppStrings.delivered),
                        content: const Text(AppStrings.receivedContext),
                        isActive: orderModel.status >= 3,
                        state: orderModel.status >= 3 ? StepState.complete : StepState.indexed,
                      )
                    ]),
              )
            ],
          ),
        ),
      ),
    );
  }
}
