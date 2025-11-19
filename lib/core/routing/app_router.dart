import 'package:craftechy_app/core/routing/routes.dart';
import 'package:craftechy_app/feature/home/ui/screen/home_screen.dart';
import 'package:craftechy_app/feature/job/ui/screen/applied_screen.dart';
import 'package:craftechy_app/feature/job/ui/screen/job_screen.dart';
import 'package:craftechy_app/feature/project/ui/screen/project_screen.dart';
import 'package:craftechy_app/feature/review/ui/screen/review_screen.dart';
import 'package:go_router/go_router.dart';

class AppRouter{
  static final GoRouter router = GoRouter(
    initialLocation: Routes.homeRoute,
    debugLogDiagnostics: true,
    routes: [
      GoRoute(
        path: Routes.homeRoute,
        name: 'home',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: Routes.jobRoute,
        name: 'jobs',
        builder: (context, state) => const JobScreen(),
      ),
      GoRoute(
        path: Routes.projectRoute,
        name: 'projects',
        builder: (context, state) => const ProjectScreen(),
      ),
      GoRoute(
        path: Routes.websiteResponseRoute,
        name: 'websiteResponse',
        builder: (context, state) => const ReviewScreen(),
      ),
      GoRoute(
        path: Routes.appliedRoute,
        name: 'applied',
        builder: (context, state) => const AppliedScreen(),
      ),
    ],
  );
}