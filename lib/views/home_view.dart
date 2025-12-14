import 'package:flutter/material.dart';
import 'package:news_app/widgets/category_tile_builder.dart';
import 'package:news_app/widgets/news_tile_builder.dart';

class HomeView extends StatefulWidget {
   const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final List categories = [
    'general',
    'business',
    'entertainment',
    'health',
    'science',
    'sports',
    'technology',
  ];

  int activeIndex = 0;
  String selectedCategory = 'general';

  void onCategorySelected(int index) {
    setState(() {
      activeIndex = index;
      selectedCategory = categories[index];
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text(
          'News Today',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            const SliverToBoxAdapter(
              child: SizedBox(height: 25),
            ),



            SliverToBoxAdapter(
              child: CategoryTileBuilder(
                onCategoryTap: onCategorySelected,
                selectedIndex:  activeIndex,
                categories: categories.cast<String>(),
              ),
            ),


            const SliverToBoxAdapter(
              child: SizedBox(height: 10),
            ),
              NewsTileBuilder(categoryName: selectedCategory,),
          ],
        ),
      ),
    );
  }
}
