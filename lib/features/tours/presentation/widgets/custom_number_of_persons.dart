import 'package:flutter/material.dart';

import '../../../../generated/l10n.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../visas/presentation/widget/Custom_Text_from_reservation.dart';

class ExpandablePersonCard extends StatelessWidget {
  final String title;
  final TextEditingController firstNameController;
  final TextEditingController lastNameController;
  final TextEditingController ageController;

  const ExpandablePersonCard({
    super.key,
    required this.title,
    required this.firstNameController,
    required this.lastNameController,
    required this.ageController,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppSizes.buttonRadius)),
      margin: EdgeInsets.symmetric(vertical: AppSizes.sm),
      elevation: 2,
      child: ExpansionTile(
        tilePadding:  EdgeInsets.symmetric(horizontal: AppSizes.md, vertical: AppSizes.xs),
        childrenPadding:  EdgeInsets.symmetric(horizontal: AppSizes.md, vertical: AppSizes.sm),
        title: Text(
          title,
          style: TextStyle(color: Colors.grey, fontSize: AppSizes.fontSizeSm),
        ),
        trailing: const Icon(Icons.arrow_drop_down),
        children: [
          CustomTextFromReservation(
            label: S.current.firstName,
            validateError: S.current.pleaseEndterValue,
            icon: Icons.person,
            controller: firstNameController,
          ),
          SizedBox(height: AppSizes.spaceBtwItems),
          CustomTextFromReservation(
            label: S.current.lastName,
            validateError: S.current.pleaseEndterValue,
            icon: Icons.person_outline,
            controller: lastNameController,
          ),
          SizedBox(height: AppSizes.spaceBtwItems),
          CustomTextFromReservation(
            label: S.current.age,
            validateError: S.current.pleaseEndterValue,
            icon: Icons.cake,
            isPhone: true,
            controller: ageController,
          ),
        ],
      ),
    );
  }
}
