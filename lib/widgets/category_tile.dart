import 'package:flutter/material.dart';

class CategoryTile extends StatelessWidget {
  const CategoryTile({super.key, required this.categoryName,required this.isSelected});
  final String categoryName;
  final bool isSelected;


  @override
  Widget build(BuildContext context) {
    return  Container(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      height: 50,
      decoration:  BoxDecoration(
        borderRadius: const BorderRadius.all(Radius.circular(18)),
        color: isSelected ? Colors.blueGrey : Colors.white,
        border: Border.all(
          color: Colors.grey[300]!,
        ),
      ),
      child:  Center(
        child: Text(
          categoryName,
          style:  TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w500,
            color: isSelected ? Colors.white : Colors.black,
          ),
        ),
      ),
    );
  }
}
