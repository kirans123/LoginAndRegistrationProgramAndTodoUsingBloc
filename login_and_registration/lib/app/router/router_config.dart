import 'package:flutter_bloc_deep_dive/app/router/route_path.dart';
import 'package:flutter_bloc_deep_dive/app/router/routes.dart';
import 'package:flutter_bloc_deep_dive/data/init/init_service.dart';
import 'package:go_router/go_router.dart';

final routerConfig = GoRouter(
  routes: $appRoutes,
  initialLocation: RoutePath.splash,
  errorBuilder: (c, s) => ErrorRoute(error: s.error!).build(c, s),
  observers: [
    logger.setRouteObserver(),
  ],
);
