import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc_deep_dive/app/init/init_dependencies.dart';
import 'package:flutter_bloc_deep_dive/app/my_app.dart';
import 'package:flutter_bloc_deep_dive/app/router/routes.dart';
import 'package:flutter_bloc_deep_dive/app/widgets/custom_error_widget.dart';
import 'package:flutter_bloc_deep_dive/utils/constants/assets.dart';

initApp() {
  runZonedGuarded(() async {
    await initDependencies();

    ErrorWidget.builder = (errorDetails) {
      return CustomErrorWidget(
        errorDetails: errorDetails,
        logoAsset: Assets.profileIcon,
        showErrorDetails: false,
        onRestart: (context) {
          const SplashRoute().pushReplacement(context);
        },
      );
    };

    runApp(
      const MyApp(),
    );
  }, (error, stack) {
    // Add better debug log here
    debugPrint('Error: $error');
    // print("Error: $error");
  });
}
