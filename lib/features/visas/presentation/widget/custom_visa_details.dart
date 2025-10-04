import 'package:flutter/material.dart';
import '../../../../generated/l10n.dart';
import '../../../../utils/constants/colors.dart';
import '../../../../utils/constants/sizes.dart';

class CustomVisaDetails extends StatelessWidget {
  final String title;
  final String type , workDuration , stayDuration , validDuration;
  final IconData icon;
  const CustomVisaDetails(
      {super.key, required this.title, required this.type , required this.stayDuration , required this.workDuration , required this.validDuration, required this.icon});
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppSizes.borderRadiusLg),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            blurRadius: AppSizes.borderRadiusMd,
            offset: Offset(0, 4),
          ),
        ],
      ),
      padding: EdgeInsets.all(AppSizes.padding),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: ColorRes.primary,
                      ),
                ),
                SizedBox(height: AppSizes.spaceBtwTexts),
                Column(
                  children: [
                    Row(
                      children: [
                        Text(
                          "${S.current.visaType} : ",
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontSize: AppSizes.fontSizeSm,
                            fontWeight: FontWeight.bold
                              ),
                        ),
                        Text(
                          type,
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontSize: AppSizes.fontSizeSm,
                              ),
                        ),
                      ],
                    ),
                    SizedBox(height:  AppSizes.spaceBtwTexts,),
                    Row(
                      children: [
                        Text(
                          "${S.current.workDuration} : ",
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontSize: AppSizes.fontSizeSm,
                            fontWeight: FontWeight.bold
                              ),
                        ),
                        Text(
                          workDuration,
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontSize: AppSizes.fontSizeSm,
                              ),
                        ),
                      ],
                    ),
                    SizedBox(height:  AppSizes.spaceBtwTexts,),
                    Row(
                      children: [
                        Text(
                          "${S.current.stayDuration} : ",
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontSize: AppSizes.fontSizeSm,
                            fontWeight: FontWeight.bold
                              ),
                        ),
                        Text(
                          stayDuration,
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontSize: AppSizes.fontSizeSm,
                              ),
                        ),
                      ],
                    ),
                    SizedBox(height:  AppSizes.spaceBtwTexts,),
                    Row(
                      children: [
                        Text(
                          "${S.current.visaValidity} : ",
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontSize: AppSizes.fontSizeSm,
                            fontWeight: FontWeight.bold
                              ),
                        ),
                        Text(
                          validDuration,
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontSize: AppSizes.fontSizeSm,
                              ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
