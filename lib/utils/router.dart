import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../screens/auth/login_screen.dart';
import '../screens/auth/register_screen.dart';
import '../screens/artist/artist_dashboard.dart';
import '../screens/company/company_dashboard.dart';
import '../screens/admin/admin_dashboard.dart';
import '../screens/splash_screen.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/splash',
    routes: [
      GoRoute(
        path: '/splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/register',
        builder: (context, state) => const RegisterScreen(),
      ),
      GoRoute(
        path: '/artist',
        builder: (context, state) => const ArtistDashboard(),
      ),
      GoRoute(
        path: '/company',
        builder: (context, state) => const CompanyDashboard(),
      ),
      GoRoute(
        path: '/admin',
        builder: (context, state) => const AdminDashboard(),
      ),
    ],
    redirect: (context, state) {
      final authProvider = Provider.of<AuthProvider>(context, listen: false);
      final isAuthenticated = authProvider.isAuthenticated;
      final userRole = authProvider.userRole;
      final location = state.uri.path;

      // If not authenticated and trying to access protected routes
      if (!isAuthenticated && 
          location != '/login' && 
          location != '/register' && 
          location != '/splash') {
        return '/login';
      }

      // If authenticated, redirect based on role
      if (isAuthenticated) {
        if (location == '/login' || location == '/register' || location == '/splash') {
          switch (userRole) {
            case 'ARTIST':
              return '/artist';
            case 'COMPANY':
              return '/company';
            case 'ADMIN':
              return '/admin';
            default:
              return '/login';
          }
        }

        // Role-based route protection
        if (location.startsWith('/artist') && userRole != 'ARTIST') {
          return '/login';
        }
        if (location.startsWith('/company') && userRole != 'COMPANY') {
          return '/login';
        }
        if (location.startsWith('/admin') && userRole != 'ADMIN') {
          return '/login';
        }
      }

      return null;
    },
  );
}

