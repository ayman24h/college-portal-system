import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/api/api_client.dart';
import 'core/storage/local_storage.dart';
import 'core/config/routes.dart';

import 'features/auth/data/data_sources/auth_remote_data_source.dart';
import 'features/auth/data/data_sources/auth_local_data_source.dart';
import 'features/auth/data/data_sources/auth_mock_data_source.dart';
import 'features/auth/data/repositories/auth_repository_impl.dart';
import 'features/auth/presentation/cubit/auth_cubit.dart';
import 'features/auth/presentation/pages/splash_page.dart';
import 'features/auth/presentation/pages/login_page.dart';

import 'features/dashboard/data/data_sources/dashboard_remote_data_source.dart';
import 'features/dashboard/data/data_sources/dashboard_mock_data_source.dart';
import 'features/dashboard/data/repositories/dashboard_repository_impl.dart';
import 'features/dashboard/presentation/cubit/dashboard_cubit.dart';
import 'features/dashboard/presentation/pages/student_dashboard_page.dart';

import 'features/courses/data/data_sources/courses_remote_data_source.dart';
import 'features/courses/data/data_sources/courses_mock_data_source.dart';
import 'features/courses/data/repositories/courses_repository_impl.dart';
import 'features/courses/presentation/cubit/catalog_cubit.dart';
import 'features/courses/presentation/pages/course_catalog_page.dart';

import 'features/cart/data/data_sources/cart_remote_data_source.dart';
import 'features/cart/data/data_sources/cart_local_data_source.dart';
import 'features/cart/data/repositories/cart_repository_impl.dart';
import 'features/cart/presentation/cubit/cart_cubit.dart';

import 'features/checkout/data/data_sources/checkout_remote_data_source.dart';
import 'features/checkout/data/data_sources/checkout_mock_data_source.dart';
import 'features/checkout/data/repositories/checkout_repository_impl.dart';
import 'features/checkout/presentation/cubit/checkout_cubit.dart';
import 'features/checkout/presentation/pages/review_page.dart';
import 'features/checkout/presentation/pages/payment_page.dart';
import 'features/checkout/presentation/pages/registration_complete_page.dart';

import 'features/content/data/data_sources/content_remote_data_source.dart';
import 'features/content/data/repositories/content_repository_impl.dart';
import 'features/content/presentation/cubit/content_cubit.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final prefs = await SharedPreferences.getInstance();
  final localStorage = LocalStorage(prefs);
  final apiClient = ApiClient(localStorage);

  // Auth
  final authRemoteDataSource = AuthRemoteDataSource(apiClient);
  final authLocalDataSource = AuthLocalDataSource(localStorage);
  final authMockDataSource = AuthMockDataSource();
  final authRepository = AuthRepository(
    authRemoteDataSource,
    authLocalDataSource,
    authMockDataSource,
    useMockData: false,
  );

  // Dashboard
  final dashboardRemoteDataSource = DashboardRemoteDataSource(apiClient);
  final dashboardMockDataSource = DashboardMockDataSource();
  final dashboardRepository = DashboardRepository(
    dashboardRemoteDataSource,
    dashboardMockDataSource,
    useMockData: false,
  );

  // Courses
  final coursesRemoteDataSource = CoursesRemoteDataSource(apiClient);
  final coursesMockDataSource = CoursesMockDataSource();
  final coursesRepository = CoursesRepository(
    coursesRemoteDataSource,
    coursesMockDataSource,
    useMockData: false,
  );

  // Cart
  final cartRemoteDataSource = CartRemoteDataSource(apiClient);
  final cartLocalDataSource = CartLocalDataSource(prefs);
  final cartRepository = CartRepository(
    cartRemoteDataSource,
    cartLocalDataSource,
    useMockData: false,
  );

  // Checkout
  final checkoutRemoteDataSource = CheckoutRemoteDataSource(apiClient);
  final checkoutMockDataSource = CheckoutMockDataSource();
  final checkoutRepository = CheckoutRepository(
    checkoutRemoteDataSource,
    checkoutMockDataSource,
    useMockData: false,
  );

  // Content
  final contentRemoteDataSource = ContentRemoteDataSource(apiClient);
  final contentRepository = ContentRepository(contentRemoteDataSource);

  runApp(
    MyApp(
      authRepository: authRepository,
      dashboardRepository: dashboardRepository,
      coursesRepository: coursesRepository,
      cartRepository: cartRepository,
      checkoutRepository: checkoutRepository,
      contentRepository: contentRepository,
    ),
  );
}

class MyApp extends StatelessWidget {
  final AuthRepository authRepository;
  final DashboardRepository dashboardRepository;
  final CoursesRepository coursesRepository;
  final CartRepository cartRepository;
  final CheckoutRepository checkoutRepository;
  final ContentRepository contentRepository;

  const MyApp({
    Key? key,
    required this.authRepository,
    required this.dashboardRepository,
    required this.coursesRepository,
    required this.cartRepository,
    required this.checkoutRepository,
    required this.contentRepository,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => AuthCubit(authRepository)),
        BlocProvider(create: (_) => DashboardCubit(dashboardRepository)),
        BlocProvider(create: (_) => CatalogCubit(coursesRepository)),
        BlocProvider(create: (_) => CartCubit(cartRepository)),
        BlocProvider(create: (_) => CheckoutCubit(checkoutRepository)),
        BlocProvider(create: (_) => ContentCubit(contentRepository)),
      ],
      child: MaterialApp(
        title: 'Modern Academy',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: Colors.blue,
          useMaterial3: true,
          scaffoldBackgroundColor: Colors.grey[100],
        ),
        initialRoute: AppRoutes.splash,
        routes: {
          AppRoutes.splash: (_) => const SplashPage(),
          AppRoutes.login: (_) => const LoginPage(),
          AppRoutes.studentDashboard: (_) => const StudentDashboardPage(),
          AppRoutes.courseCatalog: (_) => const CourseCatalogPage(),
          AppRoutes.reviewPage: (_) => const ReviewPage(),
          AppRoutes.payment: (_) => const PaymentPage(),
          AppRoutes.registrationComplete: (_) =>
              const RegistrationCompletePage(),
        },
      ),
    );
  }
}
