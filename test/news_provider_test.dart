import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:news_viewer/features/news/data/models/news_article.dart';
import 'package:news_viewer/features/news/domain/repositories/news_repository.dart';
import 'package:news_viewer/features/news/presentation/providers/news_provider.dart';

import 'news_provider_test.mocks.dart';

@GenerateMocks([NewsRepository, Connectivity])
void main() {
  late MockNewsRepository mockNewsRepository;
  late NewsProvider newsProvider;

  late MockConnectivity mockConnectivity;

  setUp(() {
    mockNewsRepository = MockNewsRepository();
    mockConnectivity = MockConnectivity();

    when(
      mockConnectivity.checkConnectivity(),
    ).thenAnswer((_) async => [ConnectivityResult.wifi]);
    when(
      mockConnectivity.onConnectivityChanged,
    ).thenAnswer((_) => Stream.value([ConnectivityResult.wifi]));

    newsProvider = NewsProvider(
      mockNewsRepository,
      connectivity: mockConnectivity,
    );
  });

  group('NewsProvider', () {
    final tArticles = [
      NewsArticle(
        source: Source(name: 'Test Source'),
        title: 'Test Title',
        publishedAt: DateTime.parse('2023-01-01'),
      ),
    ];

    test('initial state should be empty', () {
      expect(newsProvider.articles, []);
      expect(newsProvider.isLoading, false);
      expect(newsProvider.errorMessage, null);
    });

    test('should fetch news and update state successfully', () async {
      when(
        mockNewsRepository.getTopHeadlines(),
      ).thenAnswer((_) async => tArticles);

      await newsProvider.fetchNews();

      expect(newsProvider.articles, equals(tArticles));
      expect(newsProvider.isLoading, false);
      expect(newsProvider.errorMessage, null);
    });

    test('should handle error when fetching news fails', () async {
      when(
        mockNewsRepository.getTopHeadlines(),
      ).thenThrow(Exception('Failed to fetch'));

      await newsProvider.fetchNews();

      expect(newsProvider.articles, []);
      expect(newsProvider.isLoading, false);
      expect(newsProvider.errorMessage, contains('Failed to fetch'));
    });

    test('should toggle view mode', () {
      newsProvider.toggleViewMode();
      expect(newsProvider.isGridView, true);
      newsProvider.toggleViewMode();
      expect(newsProvider.isGridView, false);
    });
  });
}
