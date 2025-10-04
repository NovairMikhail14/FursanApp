import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fursan_travel_app/app/service_locator/00_service_locator.dart';
import 'package:fursan_travel_app/features/app/app.dart';
import 'package:fursan_travel_app/features/app/simple_bloc_observer.dart';
import 'features/language/presentation/controller/language_cubit.dart';
import 'utils/constants/colors.dart';
import 'utils/device/device_utility.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await DI.execute();
  await DDeviceUtils.setStatusBarColor(ColorRes.transparent);
   DDeviceUtils.initCacheHelper();
  await ScreenUtil.ensureScreenSize();
  await serviceLocator<LanguageCubit>().init();
  Bloc.observer =SimpleBlocObserver();
    runApp(const FursanApp());
}
