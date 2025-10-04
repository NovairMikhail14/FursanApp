import 'package:data_connection_checker_tv/data_connection_checker.dart';
import 'package:dio/dio.dart';
import 'package:fursan_travel_app/app/service_locator/home_service_locator.dart';
import 'package:fursan_travel_app/app/service_locator/notificaition_service_locator.dart';
import 'package:fursan_travel_app/app/service_locator/profile_service_locator.dart';
import 'package:fursan_travel_app/app/service_locator/search_service_locator.dart';
import 'package:fursan_travel_app/app/service_locator/tours_services_locator.dart';
import 'package:fursan_travel_app/app/service_locator/visas_service_locator.dart';
import 'package:fursan_travel_app/data/connection/checkNetwork.dart';
import 'package:fursan_travel_app/data/dio/dio_factory.dart';
import 'package:fursan_travel_app/data/network/app_api.dart';
import 'package:get_it/get_it.dart';
import 'authentication_service_locator.dart';
import 'contact_us_service_locator.dart';
import 'language_service_locator.dart';
import 'navigation_servise_locator.dart';

final serviceLocator = GetIt.instance;

class DI {
  static execute() async {
    /// initial depended classes for all services
    serviceLocator.registerLazySingleton(() => DioFactory());
    Dio dio = await serviceLocator<DioFactory>().getDio();
    serviceLocator.registerCachedFactory<AppServiceClient>(() => AppServiceClient(dio),);
    serviceLocator.registerLazySingleton(() => DataConnectionChecker());
    serviceLocator.registerLazySingleton<NetworkInfo>(
        () => NetworkInfoImpl(serviceLocator()));

    /// home
    await HomeServiceLocator.execute(serviceLocator);

    /// navigation
    await NavigationServiseLocator.execute(serviceLocator: serviceLocator);

    /// language
    await LanguageServiceLocator.execute(serviceLocator: serviceLocator);

    /// visa
    await VisasServiceLocator.execute(serviceLocator: serviceLocator);

    /// tours
    await ToursServicesLocator.execute(serviceLocator: serviceLocator);

    /// contact us
    await ContactUsServiceLocator.execute(serviceLocator);

    /// profile
    await ProfileServiceLocator.execute(serviceLocator: serviceLocator);

    /// notifications
    await NotificaitionServiceLocator.execute(serviceLocator: serviceLocator);

    /// authentication
    await AuthenticationServiceLocator.execute(serviceLocator: serviceLocator);
    /// search
    await SearchServiceLocator.execute(serviceLocator: serviceLocator);
  }
}
