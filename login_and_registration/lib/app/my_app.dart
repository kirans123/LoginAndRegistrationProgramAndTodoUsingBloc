import 'package:flutter/material.dart';
import 'package:flutter_bloc_deep_dive/app/app_config/environment/environment.dart';
import 'package:flutter_bloc_deep_dive/app/bloc_providers/bloc_provider_wrapper.dart';
import 'package:flutter_bloc_deep_dive/app/router/router_config.dart';
import 'package:flutter_bloc_deep_dive/app/widgets/banner_widget.dart';
import 'package:flutter_bloc_deep_dive/data/init/init_service.dart';
import 'package:flutter_bloc_deep_dive/utils/constants/constants.dart';
import 'package:flutter_bloc_deep_dive/utils/theme/app_theme.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return BannerWidget(
      show: !AppEnvironment.isProduction,
      title: appInfoService.appInfo.currentAppVersion,
      child: BlocProviderWrapper(
        child: Builder(
          builder: (context) {
            return MaterialApp.router(
              title: kAppName,
              theme: AppTheme.lightTheme,
              themeMode: ThemeMode.light,
              darkTheme: AppTheme.darkTheme,
              routerConfig: routerConfig,
              debugShowCheckedModeBanner: false,
            );
          },
        ),
      ),
    );
  }
}
