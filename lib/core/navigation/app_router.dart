import 'package:go_router/go_router.dart';
import '../../features/news/presentation/screens/news_feed_screen.dart';
import '../../features/news/presentation/screens/article_detail_screen.dart';
import '../presentation/screens/error_screen.dart';
import '../../features/news/data/models/news_article.dart';

class AppRouter {
  static final router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const NewsFeedScreen(),
        routes: [
          GoRoute(
            path: 'details',
            builder: (context, state) {
              if (state.extra is NewsArticle) {
                final article = state.extra as NewsArticle;
                return ArticleDetailScreen(article: article);
              }
              return const ErrorScreen(
                message: 'Article data is missing or invalid.',
              );
            },
          ),
        ],
      ),
    ],
  );
}
// 