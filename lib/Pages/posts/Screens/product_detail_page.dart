// lib/Pages/posts/post_detail_page.dart
import 'package:flutter/material.dart';
import 'package:interview_task/Pages/posts/widgets/post_details_widget.dart';
import 'package:interview_task/Services/api_services.dart';

import '../model/ProductDetailModel.dart';

class PostDetailPage extends StatefulWidget {
  const PostDetailPage({super.key});

  @override
  State<PostDetailPage> createState() => _PostDetailPageState();
}

class _PostDetailPageState extends State<PostDetailPage> {
  late Future<ProductDetailModel> _futureDetail;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // get argument and start fetching only once dependencies are available
    final arg = ModalRoute.of(context)!.settings.arguments;
    final idStr = arg?.toString() ?? '1';
    _futureDetail = ApiServices.getProductDetails(idStr);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
leading: GestureDetector(onTap: () {
  Navigator.of(context).pop();
},child: Icon(Icons.arrow_back_ios)),
      ),
      body: SafeArea(
        child: FutureBuilder<ProductDetailModel>(
          future: _futureDetail,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }
            if (snapshot.hasError) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Text('Error loading product: ${snapshot.error}'),
                ),
              );
            }
            if (!snapshot.hasData) {
              return const Center(child: Text('No data'));
            }
            final detail = snapshot.data!;
            return PostDetailsWidget(item: detail);
          },
        ),
      ),
    );
  }
}
