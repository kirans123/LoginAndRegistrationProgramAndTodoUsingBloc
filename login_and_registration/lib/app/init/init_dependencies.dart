import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_bloc_deep_dive/app/app_config/config.dart';
import 'package:flutter_bloc_deep_dive/data/init/init_service.dart';
import 'package:flutter_bloc_deep_dive/data/services/api/models/api_config.dart';

Future<void> initDependencies() async {
  WidgetsFlutterBinding.ensureInitialized();

  initConfig();
  initService();

  apiService.init(config: ApiConfig(baseUrl: appConfig.serverConfig.baseUrl));
  Bloc.observer = logger.setBlocObserver();

  await sharedPrefService.init();
  await appInfoService.initPackageInfo();
  errorHandlerService.recordError;
}
