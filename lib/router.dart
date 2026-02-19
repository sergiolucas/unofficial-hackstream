import 'package:go_router/go_router.dart';
import 'models/video.dart';
import 'screens/main_scaffold.dart';
import 'screens/watch_screen.dart';

final router = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const MainScaffold(),
    ),
    GoRoute(
      path: '/watch/:slug',
      builder: (_, state) {
        final video = state.extra as Video?;
        return WatchScreen(slug: state.pathParameters['slug']!, video: video);
      },
    ),
  ],
);
