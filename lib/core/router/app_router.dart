import 'package:faz/core/router/routes_name.dart';
import 'package:go_router/go_router.dart';
import '../../feature/home/ui/screens/home_screen.dart';

class AppRouter {
   static final GoRouter router = GoRouter(
    initialLocation: RouteNames.home,
        routes: [
          GoRoute(
            path: RouteNames.home,
            builder: (context, state) => HomeScreen(),
          ),
        ],
  );
}