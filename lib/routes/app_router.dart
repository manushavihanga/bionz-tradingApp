import 'package:bionz_trade/pages/auth/login_screen.dart';
import 'package:bionz_trade/pages/auth/signup_screen.dart';
import 'package:bionz_trade/pages/home/home_screen.dart';
import 'package:bionz_trade/routes/authendication_wrapper.dart';
import 'package:bionz_trade/routes/route_names.dart';
import 'package:firebase_auth/firebase_auth.dart' show FirebaseAuth;
import 'package:go_router/go_router.dart';

final goRouter = GoRouter(
  initialLocation: '/wrapper',
  redirect: (context, state) {
    final user = FirebaseAuth.instance.currentUser;

    final loggingIn = state.matchedLocation == '/login';

    if (user == null) {
      return loggingIn ? null : '/login';
    }

    if (loggingIn) {
      return '/home';
    }

    return null;
  },
  routes: [
    GoRoute(
      path: '/wrapper',
      builder: (context, state) => const AuthenticationWrapper(),
    ),
    GoRoute(
      path: '/login',
      name: RouteNames.loginScreen,
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: '/register',
      name: RouteNames.registerScreen,
      builder: (context, state) => const SignUpScreen(),
    ),
    GoRoute(
      path: '/home',
      name: RouteNames.homeScreen,
      builder: (context, state) => const HomeScreen(),
    ),
  ],
);
