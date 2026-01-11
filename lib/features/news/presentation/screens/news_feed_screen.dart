import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../providers/news_provider.dart';
import '../widgets/article_card.dart';
import 'package:news_viewer/core/presentation/screens/no_internet_screen.dart';

class NewsFeedScreen extends StatefulWidget {
  const NewsFeedScreen({super.key});

  @override
  State<NewsFeedScreen> createState() => _NewsFeedScreenState();
}

class _NewsFeedScreenState extends State<NewsFeedScreen> {
  @override
  void initState() {
    super.initState();
    // Fetch news when screen loads.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<NewsProvider>().fetchNews();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('News Viewer'),
        actions: [
          Consumer<NewsProvider>(
            builder: (context, provider, _) {
              return IconButton(
                icon: Icon(
                  provider.isGridView ? Icons.view_list : Icons.grid_view,
                ),
                onPressed: () {
                  provider.toggleViewMode();
                },
              );
            },
          ),
        ],
      ),
      body: Consumer<NewsProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!provider.hasInternet) {
            return NoInternetScreen(
              onRetry: () {
                // If retry pressed, we can try fetching even if the listener
                // didn't trigger it yet (e.g. flaky connection)
                provider.fetchNews();
              },
            );
          }

          if (provider.errorMessage != null) {
            return Center(child: Text('Error: ${provider.errorMessage}'));
          }

          if (provider.articles.isEmpty) {
            return const Center(child: Text('No articles found.'));
          }

          return provider.isGridView
              ? GridView.builder(
                  padding: const EdgeInsets.all(8),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.7,
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 8,
                  ),
                  itemCount: provider.articles.length,
                  itemBuilder: (context, index) {
                    final article = provider.articles[index];
                    return ArticleCard(
                      article: article,
                      isGrid: true,
                      onTap: () => context.go('/details', extra: article),
                    );
                  },
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(8),
                  itemCount: provider.articles.length,
                  itemBuilder: (context, index) {
                    final article = provider.articles[index];
                    return ArticleCard(
                      article: article,
                      isGrid: false,
                      onTap: () => context.go('/details', extra: article),
                    );
                  },
                );
        },
      ),
    );
  }
}
