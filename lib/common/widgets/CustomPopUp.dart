import 'package:flutter/material.dart';
import 'package:fursan_travel_app/utils/constants/sizes.dart';

class CustomMessagePopup {
  static void show({
    required BuildContext context,
    required String title,
    required String message,
    IconData icon = Icons.info,
    Color iconColor = Colors.blue,
    String buttonText = 'OK',
  }) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppSizes.borderRadiusMd)),
        title: Center(
          child: Text(

            title,
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
        content: Text(message , maxLines: 3,),
        actions: [
          // TextButton(
          //   onPressed: () => Navigator.of(ctx).pop(),
          //   child: Text(buttonText , style: TextStyle(fontSize: AppSizes.fontSizeSm),),
          // ),
        ],
      ),
    );
  }
}
