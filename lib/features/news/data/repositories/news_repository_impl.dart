import '../../domain/repositories/news_repository.dart';
import '../../data/datasources/news_remote_datasource.dart';
import '../../data/models/news_article.dart';

class NewsRepositoryImpl implements NewsRepository {
  final NewsRemoteDataSource remoteDataSource;

  NewsRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<NewsArticle>> getTopHeadlines() async {
    return await remoteDataSource.getTopHeadlines();
  }
}
