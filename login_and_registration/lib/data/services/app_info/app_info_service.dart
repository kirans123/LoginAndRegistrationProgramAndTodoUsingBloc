import 'package:flutter_bloc_deep_dive/data/services/app_info/app_info.dart';

abstract class AppInfoService {
  AppInfo get appInfo;
  Future<void> initPackageInfo();
}
