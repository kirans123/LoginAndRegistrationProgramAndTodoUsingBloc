import 'package:get_it/get_it.dart';
import 'package:flutter_bloc_deep_dive/app/app_config/app_config.dart';
import 'package:flutter_bloc_deep_dive/app/app_config/app_config_impl.dart';

final getIt = GetIt.instance;

void initConfig() {
  getIt.registerLazySingleton<AppConfig>(() => AppConfigImpl());
}

AppConfig get appConfig => getIt.get();
