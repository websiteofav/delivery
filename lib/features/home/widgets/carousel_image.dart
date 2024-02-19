import 'package:carousel_slider/carousel_slider.dart';
import 'package:deliver/constants/app_icons.dart';
import 'package:flutter/material.dart';

class CarouselImage extends StatelessWidget {
  const CarouselImage({super.key});

  @override
  Widget build(BuildContext context) {
    return CarouselSlider(
        items: AppIcons.carouselImages.map((i) {
          return Builder(
              builder: (context) => Image.network(
                    i,
                    fit: BoxFit.cover,
                    height: 200,
                  ));
        }).toList(),
        options: CarouselOptions(
            viewportFraction: 1, height: 200, autoPlay: true, autoPlayInterval: const Duration(seconds: 4)));
  }
}
