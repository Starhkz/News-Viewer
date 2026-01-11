import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:provider/provider.dart';
import 'core/navigation/app_router.dart';
import 'core/network/dio_client.dart';
import 'features/news/data/datasources/news_remote_datasource.dart';
import 'features/news/data/repositories/news_repository_impl.dart';
import 'features/news/domain/repositories/news_repository.dart';
import 'features/news/presentation/providers/news_provider.dart';

void main() async {
  await dotenv.load(fileName: ".env");
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final dioClient = DioClient();
    final newsRemoteDataSource = NewsRemoteDataSourceImpl(dioClient);
    final newsRepository = NewsRepositoryImpl(newsRemoteDataSource);

    return MultiProvider(
      providers: [
        Provider<NewsRepository>.value(value: newsRepository),
        ChangeNotifierProvider(create: (_) => NewsProvider(newsRepository)),
      ],
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        title: 'News Viewer',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        routerConfig: AppRouter.router,
      ),
    );
  }
}
