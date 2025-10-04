import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomDestinationHorizontalList extends StatelessWidget {
  const CustomDestinationHorizontalList({super.key});

  static const List<String> imageUrls = [
    "https://alfursantravel.com/assets/img/slider1.jpg",
    "https://alfursantravel.com/assets/img/slider2.jpg",
    "https://alfursantravel.com/assets/img/slider3.jpg",
  ];

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.sizeOf(context).width;
    final double height = MediaQuery.sizeOf(context).height;

    return SizedBox(
      height: height / 2.9,
      child: CarouselSlider.builder(
        itemCount: imageUrls.length,
        itemBuilder: (context, index, realIndex) {
          final imageUrl = imageUrls[index];
          return Card(
            elevation: 4.5,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8.0),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.all(Radius.circular(8.0)),
              child: CachedNetworkImage(
                imageUrl: imageUrl,
                fit: BoxFit.fill,
                width: width,
                errorWidget: (context, url, error) => const Icon(
                  Icons.error,
                  color: Colors.red,
                ),
              ),
            ),
          );
        },
        options: CarouselOptions(
          autoPlay: true,
          viewportFraction: 0.9,
          enlargeCenterPage: true,
        ),
      ),
    );
  }
}
