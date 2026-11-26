import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/di/injection_container.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'feature/all_services/presentation/bloc/services_bloc.dart';
import 'feature/all_services/presentation/bloc/services_event.dart';
import 'feature/auth/bloc/auth_bloc.dart';
import 'feature/my_bookings/my_bookings.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => sl<AuthBloc>()),
        BlocProvider(
          create: (_) => sl<ServicesBloc>()..add(GetAllServicesEvent()),
        ),
        BlocProvider(
          create: (_) => sl<BookingsBloc>()..add(const GetBookingsEvent()),
        ),
      ],
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        title: 'EpicInfo',
        theme: AppTheme.theme,
        routerConfig: AppRouter.router,
      ),
    );
  }
}
