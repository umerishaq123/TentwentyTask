
import 'package:go_router/go_router.dart';

GoRoute mapRoute(Map<String, dynamic> routeData) {
  return GoRoute(
    path: routeData['path'],
    builder: routeData['screen'],
  
    routes: routeData['children'] != null
        ? List<GoRoute>.from(
            (routeData['children'] as List).map((childRoute) => mapRoute(childRoute)),
          )
        : [],
  );
}
