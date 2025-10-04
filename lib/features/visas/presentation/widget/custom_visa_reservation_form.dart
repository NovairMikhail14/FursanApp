import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fursan_travel_app/features/visas/presentation/controllers/make_reservation/make_visa_reservation_cubit.dart';
import 'package:fursan_travel_app/utils/constants/sizes.dart';
import '../../../../generated/l10n.dart';
import '../../../../utils/device/device_utility.dart';
import 'Custom_Text_from_reservation.dart';

class CustomVisaReservationForm extends StatelessWidget {
  const CustomVisaReservationForm({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = context.read<MakeVisaReservationCubit>();

    return Container(
      height: DDeviceUtils.getScreenHeight(context),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: AppSizes.spaceBtwItems),

            /// First Name Field
            CustomTextFromReservation(
              label: S.current.firstName,
              validateError: S.current.pleaseEndterValue,
              icon: Icons.person_2,
              controller: controller.firstNameController,
            ),
            SizedBox(height: AppSizes.spaceBtwItems),

            /// Last Name Field
            CustomTextFromReservation(
              label: S.current.lastName,
              validateError: S.current.pleaseEndterValue,
              icon: Icons.perm_contact_calendar_sharp,
              controller: controller.lastNameController,
            ),
            SizedBox(height: AppSizes.spaceBtwItems),

            /// eMail
            CustomTextFromReservation(
              isMail: true,
              label: S.current.eMail,
              validateError: S.current.pleaseEndterValue,
              icon: Icons.email,
              controller: controller.eMailController,
            ),
            SizedBox(height: AppSizes.spaceBtwItems),

            /// Phone Number Field
            CustomTextFromReservation(
              isPhone: true,
              label: S.current.phoneNumber,
              validateError: S.current.pleaseEndterValue,
              icon: Icons.phone,
              controller: controller.phoneController,
            ),
            SizedBox(height: AppSizes.spaceBtwItems),

            /// Number of peoples Field
            TextFormField(
              controller: controller.numberOfPassengers,
              decoration: InputDecoration(
                labelText: S.current.numberOfPassengers,
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person_add_rounded),
              ),
            ),
            SizedBox(height: AppSizes.spaceBtwItems),

            /// Attach Files Field
            BlocBuilder<MakeVisaReservationCubit, MakeVisaReservationState>(
              builder: (context, state) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            readOnly: true,
                            decoration: InputDecoration(
                              labelText: S.current.attachFiles,
                              border: OutlineInputBorder(),
                              prefixIcon: Icon(Icons.attach_file),
                            ),
                            controller: TextEditingController(
                              text: controller.selectedFiles.isEmpty
                                  ? ""
                                  : controller.selectedFiles.map((f) => f.name).join(", "),
                            ),
                          ),
                        ),
                        IconButton(
                          icon: Icon(Icons.add_circle, color: Colors.blue),
                          onPressed: () async {
                            final result = await FilePicker.platform.pickFiles(
                              allowMultiple: true,
                            );
                            if (result != null) {
                              controller.addFiles(result.files);
                            }
                          },
                        ),
                      ],
                    ),

                    /// Show list of selected files
                    if (controller.selectedFiles.isNotEmpty)
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: controller.selectedFiles.map((file) {
                          return ListTile(
                            title: Text(file.name),
                            trailing: IconButton(
                              icon: Icon(Icons.close, color: Colors.red),
                              onPressed: () {
                                controller.removeFile(file);
                              },
                            ),
                          );
                        }).toList(),
                      ),
                  ],
                );
              },
            ),

            SizedBox(height: AppSizes.space * 2),
          ],
        ),
      ),
    );
  }
}
