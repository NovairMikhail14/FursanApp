import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fursan_travel_app/features/tours/presentation/controllers/make_reservation/make_tour_reservation_cubit.dart';

import '../../../../generated/l10n.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../../utils/device/device_utility.dart';
import '../../../visas/presentation/widget/Custom_Text_from_reservation.dart';
import 'custom_number_of_persons.dart';

class CustomTourReservationForm extends StatelessWidget {
  const CustomTourReservationForm({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MakeTourReservationCubit, MakeTourReservationState>(
      builder: (context, state) {
        final controller = context.watch<MakeTourReservationCubit>();
        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: AppSizes.spaceBtwItems),

              /// Name Field
              CustomTextFromReservation(
                label: S.current.name,
                validateError: S.current.pleaseEndterValue,
                icon: Icons.person,
                controller: controller.nameController,
              ),
              SizedBox(height: AppSizes.spaceBtwItems),


              /// Email
              CustomTextFromReservation(
                isMail: true,
                label: S.current.eMail,
                validateError: S.current.pleaseEndterValue,
                icon: Icons.email,
                controller: controller.eMailController,
              ),
              SizedBox(height: AppSizes.spaceBtwItems),

              /// Phone
              CustomTextFromReservation(
                isPhone: true,
                label: S.current.phoneNumber,
                validateError: S.current.pleaseEndterValue,
                icon: Icons.phone,
                controller: controller.phoneController,
              ),

              SizedBox(height: AppSizes.spaceBtwItems),

              /// Number of Adults
              TextFormField(
                decoration: InputDecoration(
                  labelText: S.current.numOfAdult,
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.group),
                ),
                keyboardType: TextInputType.number,
                onChanged: (value) {
                  final count = int.tryParse(value) ?? 0;
                  controller.updateNumberOfAdults(count);
                },
              ),

              for (int i = 0; i < controller.numberOfAdults; i++) ...[
                ExpandablePersonCard(
                  title: "${S.current.adult} #${i + 1}",
                  firstNameController: controller.adultFirstNameControllers[i],
                  lastNameController: controller.adultLastNameControllers[i],
                  ageController: controller.adultAgeControllers[i],
                ),
              ],
              SizedBox(height: AppSizes.spaceBtwItems),


              /// Number of Children Field
              TextFormField(
                decoration: InputDecoration(
                  labelText: S.current.numOfChild,
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.child_care),
                ),
                keyboardType: TextInputType.number,
                onChanged: (value) {
                  final count = int.tryParse(value) ?? 0;
                  controller.updateNumberOfChildren(count);
                },
              ),

              /// Dynamic child fields
              for (int i = 0; i < controller.numberOfChildren; i++) ...[
                ExpandablePersonCard(
                  title: "${S.current.child} #${i + 1}",
                  firstNameController: controller.childFirstNameControllers[i],
                  lastNameController: controller.childLastNameControllers[i],
                  ageController: controller.childAgeControllers[i],
                ),
              ],

              SizedBox(height: AppSizes.spaceBtwItems),

              /// Choose date
              GestureDetector(
                onTap: () {
                  FocusScope.of(context).unfocus(); // Dismiss keyboard
                  controller.pickStartDate(context); // Show date picker
                },
                child: AbsorbPointer(
                  child: TextFormField(
                    controller: controller.startDateController,
                    decoration: InputDecoration(
                      labelText: S.current.startDate,
                      alignLabelWithHint: true,
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.date_range),
                      contentPadding: EdgeInsets.symmetric(
                        vertical: AppSizes.md,
                        horizontal: AppSizes.xmd,
                      ),
                    ),
                  ),
                ),
              ),

              SizedBox(height: AppSizes.space * 2),
            ],
          ),
        );
      },
    );
  }
}
