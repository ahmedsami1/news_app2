import 'package:flutter/material.dart';
import 'package:news_app/widgets/news_tile_builder.dart';

class CategoryView extends StatelessWidget {
  const CategoryView({super.key, required this.categoryName});

  final String categoryName ;

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: const Icon(Icons.arrow_back_ios)
        ),
        backgroundColor: Colors.white,
        title:  Text(
          categoryName,
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
      body:  CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          NewsTileBuilder(categoryName: categoryName,),
        ],
      ),
    );
  }
}
