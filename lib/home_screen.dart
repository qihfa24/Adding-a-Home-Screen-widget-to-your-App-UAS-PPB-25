import 'package:flutter/material.dart';
import 'package:home_widget/home_widget.dart';

import 'article_screen.dart';
import 'news_data.dart';
import 'main.dart'; // untuk androidWidgetName

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  /// 🔹 Fungsi inti: kirim data ke Home Screen Widget
  Future<void> _updateHomeScreenWidget(String title, String description) async {
    await HomeWidget.saveWidgetData<String>('headline_title', title);
    await HomeWidget.saveWidgetData<String>(
      'headline_description',
      description,
    );

    await HomeWidget.updateWidget(androidName: androidWidgetName);
  }

  @override
  Widget build(BuildContext context) {
    final articles = getNewsStories();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Top Stories'),
        centerTitle: false,
        titleTextStyle: const TextStyle(
          fontSize: 30,
          fontWeight: FontWeight.bold,
          color: Colors.black,
        ),
      ),
      body: ListView.separated(
        separatorBuilder: (context, idx) => const Divider(),
        itemCount: articles.length,
        itemBuilder: (context, idx) {
          final article = articles[idx];

          return ListTile(
            key: Key('$idx ${article.hashCode}'),
            title: Text(article.title),
            subtitle: Text(article.description),

            /// 🔥 INI INTI CODELAB
            onTap: () async {
              // 1️⃣ Update widget
              await _updateHomeScreenWidget(article.title, article.description);

              // 2️⃣ Buka detail artikel
              if (!context.mounted) return;
              Navigator.of(context).push(
                MaterialPageRoute<ArticleScreen>(
                  builder: (context) {
                    return ArticleScreen(article: article);
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
