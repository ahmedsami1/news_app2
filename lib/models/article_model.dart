class ArticleModel {



  factory ArticleModel.fromJson(Map<String, dynamic> json) {
    return ArticleModel(
      imageUrl: json['urlToImage'],
      title: json['title'],
      description: json['description'],
      url: json['url'],
    );

  }


  ArticleModel({
    required this.imageUrl,
    required this.title,
    required this.description,
    this.url,
  });

  final String? imageUrl;
  final String? title;
  final String? description;
  final String? url;


}

