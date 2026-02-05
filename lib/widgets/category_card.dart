import 'package:flutter/material.dart';
import '../models/category.dart';
import '../Resources/app_constants.dart';

class CategoryCard extends StatelessWidget {
  final Category category;
  final VoidCallback onTap;

  const CategoryCard({
    Key? key,
    required this.category,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.backgroundColor,
              border: Border.all(color: Colors.grey.shade200, width: 2),
            ),
            child: Center(
              child: Icon(
                _getCategoryIcon(category.name),
                size: 30,
                color: AppColors.primaryColor,
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            category.name,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: AppColors.textDark,
            ),
          ),
        ],
      ),
    );
  }

  IconData _getCategoryIcon(String categoryName) {
    switch (categoryName.toLowerCase()) {
      case 'beauty':
        return Icons.face;
      case 'fashion':
        return Icons.checkroom;
      case 'kids':
        return Icons.child_care;
      case 'mens':
        return Icons.man;
      case 'womens':
        return Icons.woman;
      default:
        return Icons.category;
    }
  }
}