import 'package:flutter/material.dart';
import '../Resources/app_constants.dart';

class SearchBarWidget extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback? onVoiceSearch;

  const SearchBarWidget({
    Key? key,
    required this.controller,
    this.onVoiceSearch,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppConstants.padding),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.backgroundColor,
          borderRadius: BorderRadius.circular(8),
        ),
        child: TextField(
          controller: controller,
          decoration: InputDecoration(
            hintText: 'Search any Product...',
            hintStyle: TextStyle(
              color: AppColors.textGrey.withOpacity(0.6),
              fontSize: 14,
            ),
            prefixIcon: const Icon(Icons.search, color: AppColors.textGrey),
            suffixIcon: IconButton(
              icon: const Icon(Icons.mic_none, color: AppColors.textGrey),
              onPressed: onVoiceSearch,
            ),
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          ),
        ),
      ),
    );
  }
}