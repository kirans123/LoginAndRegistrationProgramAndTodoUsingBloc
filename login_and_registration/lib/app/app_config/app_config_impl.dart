import 'package:flutter_bloc_deep_dive/app/app_config/app_config.dart';
import 'package:flutter_bloc_deep_dive/app/app_config/environment/environment.dart';
import 'package:flutter_bloc_deep_dive/app/app_config/models/server_config.dart';

class AppConfigImpl extends AppConfig {
  final ServerConfig _serverConfig = ServerConfig(
    baseUrl: AppEnvironment.baseUrl,
  );
  @override
  ServerConfig get serverConfig => _serverConfig;
}
