import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/downloader_provider.dart';
import 'utils/app_theme.dart';
import 'views/main_navigation_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const TiktokDownloaderApp());
}

class TiktokDownloaderApp extends StatelessWidget {
  const TiktokDownloaderApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => DownloaderProvider(),
      child: MaterialApp(
        title: 'TikTok Downloader iOS',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.darkTheme,
        home: const MainNavigationScreen(),
      ),
    );
  }
}
