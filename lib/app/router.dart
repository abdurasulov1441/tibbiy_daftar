import 'package:go_router/go_router.dart';
import 'package:tibbiy_daftar/pages/user/home_page.dart';
import 'package:tibbiy_daftar/pages/sign/login/login_page.dart';

abstract class Routes {
  static const homePage = '/homePage';
  static const loginPage = '/loginPage';
}

String _initialLocation() {
  return Routes.homePage;
}

Object? _initialExtra() {
  return {};
}

final router = GoRouter(
  initialLocation: _initialLocation(),
  initialExtra: _initialExtra(),
  routes: [
    GoRoute(
      path: Routes.homePage,
      builder: (context, state) => const HomePage(),
    ),
    GoRoute(
      path: Routes.loginPage,
      builder: (context, state) => const LoginPage(),
    ),
  ],
);
