import 'package:flutter/material.dart';
import 'package:fursan_travel_app/common/widgets/appbar/appbar.dart';
import 'package:fursan_travel_app/features/authentication/presentation/singUp/widget/sing_up_body.dart';
import 'package:fursan_travel_app/utils/constants/sizes.dart';
import '../../../../generated/l10n.dart';

class DSignupScreen extends StatelessWidget {
  const DSignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DAppBar(
        showBackArrow: true,
        title: S.current.singUp,
        fontSize: AppSizes.fontSizeSm * 1.15,
      ),
      body: const SingUpBody()
    );
  }
}
