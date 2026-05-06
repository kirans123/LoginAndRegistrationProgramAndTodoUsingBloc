import 'package:flutter_bloc_deep_dive/utils/constants/map.dart';

class ServerConfig {
  String baseUrl;

  ServerConfig({required this.baseUrl});

  Map<String, dynamic> toJson() {
    return {
      'baseUrl': baseUrl,
    };
  }

  @override
  String toString() {
    return 'ServerConfig : ${toJson().toPretty()}';
  }
}
