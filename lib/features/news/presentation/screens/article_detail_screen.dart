import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:news_viewer/features/news/presentation/widgets/image_placeholder.dart';
import 'package:news_viewer/utils/date_time_extention.dart';
import '../../data/models/news_article.dart';

class ArticleDetailScreen extends StatelessWidget {
  final NewsArticle? article;

  const ArticleDetailScreen({super.key, this.article});

  @override
  Widget build(BuildContext context) {
    if (article == null) {
      return Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        body: const Center(child: Text('Article not found')),
      );
    }

    final validArticle = article!;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          _sliverAppBar(context, validArticle),
          SliverToBoxAdapter(child: _buildBody(context, validArticle)),
        ],
      ),
    );
  }

  Widget _sliverAppBar(BuildContext context, NewsArticle article) {
    return SliverAppBar(
      leading: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.black.withValues(alpha: 0.3),
            shape: BoxShape.circle,
          ),
          child: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ),
      ),
      expandedHeight: 300.0,
      pinned: true,
      stretch: true,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      flexibleSpace: FlexibleSpaceBar(
        background: Stack(
          fit: StackFit.expand,
          children: [
            _imageWidget(article.urlToImage, article.url ?? article.title),
            _gradientOverlay(),
          ],
        ),
      ),
    );
  }

  Widget _buildBody(BuildContext context, NewsArticle article) {
    return Container(
      padding: const EdgeInsets.all(20.0),
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      transform: Matrix4.translationValues(0.0, -20.0, 0.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 12),
          _newsSourceChip(context, article),
          const SizedBox(height: 12),
          Text(
            article.title,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
              height: 1.3,
            ),
          ),
          const SizedBox(height: 16),
          _newsDataRow(context, article),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 16),
            child: Divider(),
          ),
          if (article.description != null) ...[
            Text(
              article.description!,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.w500,
                fontStyle: FontStyle.italic,
                color: Colors.grey[700],
              ),
            ),
            const SizedBox(height: 24),
          ],
          Text(
            article.content ?? '',
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(height: 1.6, fontSize: 16),
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _imageWidget(String? imageUrl, String tag) {
    if (imageUrl == null || imageUrl.isEmpty) {
      return Container(
        color: Colors.grey[300],
        child: const Center(
          child: Icon(Icons.newspaper, size: 64, color: Colors.grey),
        ),
      );
    }

    return Hero(
      tag: tag,
      child: CachedNetworkImage(
        imageUrl: imageUrl,
        fit: BoxFit.cover,
        placeholder: (context, url) => Container(color: Colors.grey[200]),
        errorWidget: (context, url, error) => ImagePlaceholder(size: 64),
      ),
    );
  }

  Widget _gradientOverlay() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.black.withValues(alpha: 0.6),
            Colors.transparent,
            Colors.black.withValues(alpha: 0.3),
          ],
          stops: const [0.0, 0.3, 1.0],
        ),
      ),
    );
  }

  Widget _newsSourceChip(BuildContext context, NewsArticle article) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Theme.of(context).primaryColor.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        article.source.name,
        style: TextStyle(
          color: Theme.of(context).primaryColor,
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
      ),
    );
  }

  Widget _newsDataRow(BuildContext context, NewsArticle article) {
    return Row(
      children: [
        const Icon(Icons.access_time_rounded, size: 16, color: Colors.grey),
        const SizedBox(width: 4),
        Text(
          article.publishedAt.articleTime,
          style: Theme.of(context).textTheme.bodySmall,
        ),
        if (article.author != null) ...[
          const SizedBox(width: 16),
          const Icon(
            Icons.person_outline_rounded,
            size: 16,
            color: Colors.grey,
          ),
          const SizedBox(width: 4),
          Expanded(
            child: Text(
              article.author!,
              style: Theme.of(context).textTheme.bodySmall,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ],
    );
  }
}
