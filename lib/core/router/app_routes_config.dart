import 'package:flutter_task/presentation/root_page.dart';
import 'package:get/get.dart';

import 'middleware/auth_middleware.dart';
part "router_name.dart";

class RouteManager {
  static final _authMiddleware = AuthMiddleware();

  static AuthMiddleware get getauthMiddleware => _authMiddleware;

  static List<GetPage> get pages => [
    GetPage(
      name: RouterName.ROOT,
      page: () => RootPage(),
      middlewares: [getauthMiddleware],
    ),
  ];
}
