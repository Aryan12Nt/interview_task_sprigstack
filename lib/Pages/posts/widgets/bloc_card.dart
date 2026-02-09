import 'package:flutter/material.dart';
import 'package:interview_task/Constants/app_colors.dart';
import 'package:interview_task/Constants/asset_helper.dart';
import 'package:interview_task/Routes/routes.dart';

import '../model/ProductModel.dart';

class BlocCard extends StatelessWidget {
  final Posts post;

  const BlocCard({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.of(
          context,
        ).pushNamed(Routes.postDetailPage, arguments: post.id.toString());
      },
      child: Container(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(
              AssetHelper.loginImage,
              height: 185,
              width: double.infinity,
              fit: BoxFit.cover,
            ),

            SizedBox(height: 20),
            Text(
              'Alec Whitten • 17 Jan 2022',
              style: TextStyle(
                color: AppColors.primary,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: 6),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    post.title ?? '--',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                      color: AppColors.grey900Color,
                    ),
                  ),
                ),
                SizedBox(
                  width: 32, // fixed space for icon + gap
                  child: Align(
                    alignment: Alignment.topRight,
                    child: Image.asset(
                      AssetHelper.tagIcon,
                      height: 28,
                      width: 24,
                    ),
                  ),
                ),
              ],
            ),


            SizedBox(height: 6),
            Text(
              post.body ?? '--',
              style: TextStyle(
                fontWeight: FontWeight.w400,
                fontSize: 12,
                color: AppColors.grey500Color,
              ),
            ),
            SizedBox(height: 6),
            Wrap(
              children:
                  post.tags?.map((tag) {
                    return Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      margin: EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        color: AppColors.indigoColor,
                        borderRadius: BorderRadius.circular(20),
                      ),

                      child: Text(
                        tag,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: AppColors.indigo700Color,
                        ),
                      ),
                    );
                  }).toList() ??
                  [],
            ),
            SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}
