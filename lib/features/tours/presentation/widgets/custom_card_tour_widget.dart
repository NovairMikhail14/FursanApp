import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../../../common/custom_ui.dart';
import '../../../../utils/constants/colors.dart';
import '../../../../utils/constants/sizes.dart';

class CustomCardTourWidget extends StatelessWidget {
  final String imagePath;

  const CustomCardTourWidget({
    super.key,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 8,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSizes.borderRadiusLg),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppSizes.borderRadiusLg),
        child: CachedNetworkImage(
          scale: 0.8,
          imageUrl: imagePath,
          placeholder: (context, url) => Center(
            child: CustomUI.simpleLoader(),
          ),
          errorWidget: (context, url, error) => const Icon(
            Icons.error,
            color: Colors.red,
          ),
          fit: BoxFit.cover,
          width: double.infinity,
          height:
              AppSizes.productItemHeight * 1.3, // Fixed height for the card
        ),
      ),
    );
  }
}
