import 'package:deliver/constants/app_colors.dart';
import 'package:deliver/constants/app_strings.dart';
import 'package:deliver/constants/text_style.dart';
import 'package:deliver/features/account/models/order.dart';
import 'package:deliver/features/admin/bloc/admin_bloc.dart';
import 'package:deliver/features/auth/bloc/auth_bloc.dart';
import 'package:deliver/features/home/widgets/home_screen_app_bar.dart';
import 'package:deliver/utils/utils.dart';
import 'package:deliver/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OrderDetailsScreen extends StatefulWidget {
  static const String routeName = "order-details";

  final OrderModel orderModel;
  const OrderDetailsScreen({super.key, required this.orderModel});

  @override
  State<OrderDetailsScreen> createState() => _OrderDetailsScreenState();
}

class _OrderDetailsScreenState extends State<OrderDetailsScreen> {
  @override
  void initState() {
    context.read<AdminBloc>().currentOrderStatus = widget.orderModel.status;
    super.initState();
  }

  Widget build(BuildContext context) {
    final isAdmin = (context.read<AuthBloc>().userModel?.type ?? "") == "admin";
    final orderedAt = Utils.convertFromMilliSecondSinceEpoch(widget.orderModel.orderedAt);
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
                    Text('${AppStrings.orderId}:       ${widget.orderModel.id}'),
                    Text('${AppStrings.orderTotal}:  ${AppStrings.rupeeSymbol} ${widget.orderModel.totalPrice}'),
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
                    for (int i = 0; i < widget.orderModel.products.length; i++) ...[
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Image.network(
                            widget.orderModel.products[i].images[0],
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
                                  widget.orderModel.products[i].name,
                                  style: boldStyle(context: context, fontSize: 18),
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: 2,
                                ),
                                Text(
                                  "${AppStrings.productQuantity}: ${widget.orderModel.quantity[i].toString()}",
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
              BlocBuilder<AdminBloc, AdminState>(
                builder: (context, state) {
                  final adminBloc = context.read<AdminBloc>();
                  return Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      border: Border.all(color: AppColors.black12),
                    ),
                    child: Stepper(
                        currentStep: adminBloc.currentOrderStatus,
                        controlsBuilder: (context, details) {
                          if (isAdmin && adminBloc.currentOrderStatus < 3) {
                            return CustomButton(
                              text: AppStrings.done,
                              textStyle: semiBold500Style(context: context, fontColor: AppColors.black, fontSize: 12),
                              onPressed: () {
                                adminBloc.add(ChangeOrderStatusEvent(context: context, orderModel: widget.orderModel));
                              },
                              height: 50,
                              borderRadius: BorderRadius.circular(32),
                              color: AppColors.selectedNavBarColor,
                              borderColor: AppColors.selectedNavBarColor,
                            );
                          }
                          return const SizedBox();
                        },
                        physics: const NeverScrollableScrollPhysics(),
                        steps: [
                          Step(
                              title: const Text(AppStrings.pending),
                              content: const Text(AppStrings.orderYetToBeDelivered),
                              isActive: adminBloc.currentOrderStatus > 0,
                              state: adminBloc.currentOrderStatus > 0 ? StepState.complete : StepState.indexed),
                          Step(
                            title: const Text(AppStrings.completed),
                            content: const Text(AppStrings.completedContext),
                            isActive: adminBloc.currentOrderStatus > 1,
                            state: adminBloc.currentOrderStatus > 1 ? StepState.complete : StepState.indexed,
                          ),
                          Step(
                            title: const Text(AppStrings.received),
                            content: const Text(AppStrings.receivedContext),
                            isActive: adminBloc.currentOrderStatus > 2,
                            state: adminBloc.currentOrderStatus > 2 ? StepState.complete : StepState.indexed,
                          ),
                          Step(
                            title: const Text(AppStrings.delivered),
                            content: const Text(AppStrings.receivedContext),
                            isActive: adminBloc.currentOrderStatus >= 3,
                            state: adminBloc.currentOrderStatus >= 3 ? StepState.complete : StepState.indexed,
                          )
                        ]),
                  );
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}
