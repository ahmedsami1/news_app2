import 'package:flutter/material.dart';
import 'package:news_app/models/article_model.dart';
import 'package:news_app/views/news_details.dart';

class NewsTile extends StatelessWidget {
  const NewsTile({super.key, required this.articleModel});
  final ArticleModel articleModel;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 10.0),
      child: GestureDetector(
        onTap: () {

          Navigator.push(
              context, MaterialPageRoute(
              builder: (context) => NewsDetails(newsUrl: articleModel.url.toString())
          )
          );
        },
        child: Card(
          color: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
          elevation: 4.0,
          shadowColor: Colors.grey.shade50,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: const BorderRadiusGeometry.only(
                  topRight: Radius.circular(10),
                  topLeft: Radius.circular(10),
                ),
                child: articleModel.imageUrl !=null ?  Image.network(
                  articleModel.imageUrl!,
                  height: 220,
                  width: double.infinity,
                  fit: BoxFit.cover,
                )
                : Container(
                  height: 220,
                  width: double.infinity,
                  color: Colors.grey,
                  child: const Icon(Icons.image, size: 100, color: Colors.white,),
                ),
              ),
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.only(right: 20.0, left: 20.0, bottom: 20.0),
                child: Column(
                  children: [

                    Text(
                      articleModel.title !=null ?
                      articleModel.title! : 'No Title',
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2,
                    ),
                     Text(
                       articleModel.description !=null ?
                       articleModel.description! : 'No description available',
                      style: const TextStyle(color: Colors.grey, fontSize: 16),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2,
                    ),
                  ],
                ),
              )

            ],
          ),
        ),
      ),
    );
  }
}
