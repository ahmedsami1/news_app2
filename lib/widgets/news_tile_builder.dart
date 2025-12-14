import 'package:flutter/material.dart';
import 'package:news_app/models/article_model.dart';
import 'package:news_app/service/news_api.dart';
import 'package:news_app/widgets/news_list_view.dart';

class NewsTileBuilder extends StatefulWidget {
      const NewsTileBuilder({super.key, required this.categoryName,});

     final String categoryName;

  @override
  State<NewsTileBuilder> createState() => _NewsTileBuilderState();

}
class _NewsTileBuilderState extends State<NewsTileBuilder> {
  late Future<List<ArticleModel>> future;
  @override
  void initState() {
    super.initState();
     future = NewsApi().getNews(widget.categoryName);
  }

  @override
  void didUpdateWidget(covariant NewsTileBuilder oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.categoryName != widget.categoryName) {
      future = NewsApi().getNews(widget.categoryName);
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return  FutureBuilder<List<ArticleModel>>(
        future: future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const SliverFillRemaining(
              child: Center(
                child: CircularProgressIndicator(
                  color: Colors.black,
                ),
              ),
            );
          } else if (snapshot.hasError) {
            return const SliverFillRemaining(
              child: Center(
                child: Text(
                  'Error fetching articles',
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.black54,
                  ),
                ),
              ),
            );
          } else {
            final articles = snapshot.data as List<ArticleModel>;
            if (articles.isNotEmpty) {
              return NewsListView(articles: articles);
            } else {
              return const SliverFillRemaining(
                child: Center(
                  child: Text(
                    'No articles available',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.black54,
                    ),
                  ),
                ),
              );
            }
          }
        },
    );
  }
}