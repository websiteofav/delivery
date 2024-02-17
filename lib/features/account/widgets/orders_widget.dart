import 'package:deliver/constants/app_colors.dart';
import 'package:deliver/constants/app_strings.dart';
import 'package:deliver/constants/text_style.dart';
import 'package:deliver/features/account/widgets/product_item.dart';
import 'package:flutter/material.dart';

class OrdersWidget extends StatelessWidget {
  const OrdersWidget({super.key});

  @override
  Widget build(BuildContext context) {
    List list = [
      "https://plus.unsplash.com/premium_photo-1676031940533-8f1ac6a07268?w=1400&auto=format&fit=crop&q=60&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8Y2xvdGhlc3xlbnwwfHwwfHx8MA%3D%3D",
      "https://plus.unsplash.com/premium_photo-1676031940533-8f1ac6a07268?w=1400&auto=format&fit=crop&q=60&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8Y2xvdGhlc3xlbnwwfHwwfHx8MA%3D%3D",
      "https://plus.unsplash.com/premium_photo-1676031940533-8f1ac6a07268?w=1400&auto=format&fit=crop&q=60&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8Y2xvdGhlc3xlbnwwfHwwfHx8MA%3D%3D",
      "https://plus.unsplash.com/premium_photo-1676031940533-8f1ac6a07268?w=1400&auto=format&fit=crop&q=60&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8Y2xvdGhlc3xlbnwwfHwwfHx8MA%3D%3D",
    ];
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(AppStrings.yourOrders,
                  style: semiBold600Style(context: context, fontColor: AppColors.black, fontSize: 18)),
              Row(
                children: [
                  Text(AppStrings.seeAll,
                      style: semiBold600Style(context: context, fontColor: AppColors.secondaryColor, fontSize: 14)),
                  const Icon(
                    Icons.arrow_forward_ios_outlined,
                    color: AppColors.secondaryColor,
                    size: 14,
                  )
                ],
              )
            ],
          ),
        ),
        Container(
            height: 200,
            // padding: EdgeInsets,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: 4,
              itemBuilder: ((context, index) {
                return ProductItem(
                  image: list[index],
                );
              }),
            ))
      ],
    );
  }
}
