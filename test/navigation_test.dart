import 'package:flutter/material.dart';

import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:provider/provider.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:news_viewer/core/navigation/app_router.dart';
import 'package:news_viewer/core/presentation/screens/error_screen.dart';
import 'package:news_viewer/features/news/presentation/providers/news_provider.dart';

import 'news_provider_test.mocks.dart';

void main() {
  testWidgets(
    'Navigating to details without article extra shows ErrorScreen.',
    (WidgetTester tester) async {
      final mockRepo = MockNewsRepository();
      when(mockRepo.getTopHeadlines()).thenAnswer((_) async => []);

      final mockConnectivity = MockConnectivity();
      when(
        mockConnectivity.checkConnectivity(),
      ).thenAnswer((_) async => [ConnectivityResult.wifi]);
      when(
        mockConnectivity.onConnectivityChanged,
      ).thenAnswer((_) => Stream.value([ConnectivityResult.wifi]));

      final provider = NewsProvider(mockRepo, connectivity: mockConnectivity);

      await tester.pumpWidget(
        ChangeNotifierProvider<NewsProvider>.value(
          value: provider,
          child: MaterialApp.router(routerConfig: AppRouter.router),
        ),
      );

      // Initial screen should be news feed
      expect(find.text('News Viewer'), findsOneWidget);
      // Navigate to details with invalid extra
      AppRouter.router.go('/details', extra: 'Not an article');
      await tester.pumpAndSettle();

      expect(find.byType(ErrorScreen), findsOneWidget);
      expect(find.text('Article data is missing or invalid.'), findsOneWidget);
    },
  );
}
