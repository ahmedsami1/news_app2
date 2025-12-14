import 'package:flutter/material.dart';
import 'package:news_app/widgets/category_tile.dart';

class CategoryTileBuilder extends StatelessWidget {
  const CategoryTileBuilder({
    super.key,
    required this.selectedIndex,
    required this.categories,
    required this.onCategoryTap,
  });

  final int selectedIndex;
  final List<String> categories;
  final Function(int) onCategoryTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,
      child: ListView.builder(
        physics: const BouncingScrollPhysics(),
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        itemBuilder: (context, index) => GestureDetector(
          onTap: () {
            onCategoryTap(index);
          },
          child: Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: CategoryTile(
              isSelected: selectedIndex == index,
              categoryName: categories[index],
            ),
          ),
        ),
      ),
    );
  }
}
