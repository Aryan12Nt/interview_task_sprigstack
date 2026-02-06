// lib/Pages/posts/widgets/post_details_widget.dart
import 'package:flutter/material.dart';
import 'package:interview_task/Constants/app_colors.dart';
import 'package:interview_task/Constants/asset_helper.dart';

import '../model/ProductDetailModel.dart';

class PostDetailsWidget extends StatelessWidget {
  final ProductDetailModel item;

  const PostDetailsWidget({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            item.brand ?? '--',
            style: const TextStyle(fontSize: 12, color: Colors.grey),
          ),
          const SizedBox(height: 6),

          Text(
            item.title ?? '--',
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 18,
              color: AppColors.grey900Color,
            ),
          ),
          const SizedBox(height: 12),

          Text(
            'By ${item.brand ?? 'Unknown'} • ${item.meta?.createdAt != null ? item.meta!.createdAt!.split("T").first : 'Date unknown'}',
            style: TextStyle(
              color: AppColors.primary,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 12),

          (item.thumbnail != null && item.thumbnail!.isNotEmpty)
              ? Image.network(
            item.thumbnail!,
            height: 185,
            width: double.infinity,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Image.asset(
                AssetHelper.loginImage,
                height: 185,
                width: double.infinity,
                fit: BoxFit.cover,
              );
            },
          )
              : Image.asset(
            AssetHelper.loginImage,
            height: 185,
            width: double.infinity,
            fit: BoxFit.cover,
          ),

          const SizedBox(height: 12),

          Text(
            item.description ?? '--',
            style: TextStyle(
              fontWeight: FontWeight.w400,
              fontSize: 14,
              color: AppColors.grey500Color,
            ),
          ),

          const SizedBox(height: 12),

          Text(
            item.returnPolicy ?? '--',
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 14,
              color: Colors.black,
            ),
          ),

          const SizedBox(height: 30),
          TextField(
            maxLines: 4,
            decoration: InputDecoration(
              hintText: "Write your comment here...",
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(color: AppColors.primary),
              ),
              contentPadding: const EdgeInsets.all(12),
            ),
          ),

          const SizedBox(height: 12),

          SizedBox(
            width: double.infinity,
            height: 45,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text(
                "Submit Comment",
                style: TextStyle(fontWeight: FontWeight.w600,color: Colors.white),
              ),
            ),
          ),

          const SizedBox(height: 40),
        ],
      ),
    );
  }
}
