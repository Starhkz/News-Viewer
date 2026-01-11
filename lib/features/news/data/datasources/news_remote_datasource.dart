import '../../../../core/constants/api_constants.dart';
import '../../../../core/constants/env_constants.dart';
import '../../../../core/network/dio_client.dart';
import '../models/news_article.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

abstract class NewsRemoteDataSource {
  Future<List<NewsArticle>> getTopHeadlines();
}

class NewsRemoteDataSourceImpl implements NewsRemoteDataSource {
  final DioClient _dioClient;

  NewsRemoteDataSourceImpl(this._dioClient);

  @override
  Future<List<NewsArticle>> getTopHeadlines() async {
    try {
      final apiKey = dotenv.env[EnvConstants.newsApiKey];
      final response = await _dioClient.get(
        ApiConstants.topHeadlines,
        queryParameters: {'country': 'us', 'apiKey': apiKey},
      );

      final data = response.data;

      if (data['status'] == 'ok') {
        final List<dynamic> articlesJson = data['articles'];
        return List<NewsArticle>.from(
          articlesJson.map((json) => NewsArticle.fromJson(json)),
        );
      } else {
        throw Exception('Failed to load news: ${data['message']}');
      }
    } catch (e) {
      rethrow;
    }
  }
}
