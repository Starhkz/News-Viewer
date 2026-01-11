import '../../data/models/news_article.dart';

abstract class NewsRepository {
  Future<List<NewsArticle>> getTopHeadlines();
}
