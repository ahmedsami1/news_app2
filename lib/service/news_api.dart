import 'package:dio/dio.dart';
import 'package:news_app/models/article_model.dart';



class NewsApi {
  final Dio dio = Dio();
  final String _baseUrl = 'https://newsapi.org/v2/top-headlines?country=us&apiKey=';
  final String _apiKey = 'ac9d86635f6e4ef2ae1c8114739c7cb4';

  Future<List<ArticleModel>> getNews(String category) async {

    try {
      final Response response = await dio.get('$_baseUrl$_apiKey&category=$category');

      final Map<String, dynamic> data = response.data;

      final List<dynamic> articles = data['articles'];

      final List<ArticleModel> articleList = [];

      for (var article in articles) {
            articleList.add(ArticleModel.fromJson(article));
          }

      return articleList;
    } on DioException {
      return [];
    }

  }

}