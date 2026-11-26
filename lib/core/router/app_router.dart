import 'package:go_router/go_router.dart';
import '../../feature/splash/splash_screen.dart';
import '../../feature/auth/login_screen.dart';
import '../../feature/auth/register_screen.dart';
import '../../feature/nav/main_shell.dart';
import '../../feature/all_services/domain/entities/all_services_entity.dart';
import '../../feature/all_services/presentation/screens/service_detail_screen.dart';
import '../../feature/my_bookings/presentation/screens/booking_form_screen.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(path: '/', builder: (_, __) => const SplashScreen()),
      GoRoute(path: '/login', builder: (_, __) => const LoginScreen()),
      GoRoute(path: '/register', builder: (_, __) => const RegisterScreen()),

      // ── Authenticated shell — BottomNav Cubit manages tabs ───────────
      GoRoute(path: '/home', builder: (_, __) => const MainShell()),

      // ── Detail screens pushed on top of the shell ────────────────────
      GoRoute(
        path: '/service-detail',
        builder: (_, state) {
          final extra = state.extra as AllServicesEntity? ??
              const AllServicesEntity();
          return ServiceDetailScreen(service: extra);
        },
      ),
      GoRoute(
        path: '/booking',
        builder: (_, state) {
          final extra = state.extra as Map<String, dynamic>? ?? {};
          return BookingFormScreen(service: extra);
        },
      ),
    ],
  );
}
