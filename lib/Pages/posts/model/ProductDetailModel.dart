// lib/Pages/posts/model/product_detail_model.dart
class ProductDetailModel {
  int? id;
  String? title;
  String? description;
  String? category;
  double? price;
  double? discountPercentage;
  double? rating;
  int? stock;
  List<String> tags;
  String? brand;
  String? sku;
  int? weight;
  Dimensions? dimensions;
  String? warrantyInformation;
  String? shippingInformation;
  String? availabilityStatus;
  List<Reviews> reviews;
  String? returnPolicy;
  int? minimumOrderQuantity;
  Meta? meta;
  List<String> images;
  String? thumbnail;

  ProductDetailModel({
    this.id,
    this.title,
    this.description,
    this.category,
    this.price,
    this.discountPercentage,
    this.rating,
    this.stock,
    List<String>? tags,
    this.brand,
    this.sku,
    this.weight,
    this.dimensions,
    this.warrantyInformation,
    this.shippingInformation,
    this.availabilityStatus,
    List<Reviews>? reviews,
    this.returnPolicy,
    this.minimumOrderQuantity,
    this.meta,
    List<String>? images,
    this.thumbnail,
  })  : tags = tags ?? [],
        reviews = reviews ?? [],
        images = images ?? [];

  factory ProductDetailModel.fromJson(Map<String, dynamic>? json) {
    if (json == null) return ProductDetailModel();

    double? toDouble(dynamic v) {
      if (v == null) return null;
      if (v is double) return v;
      if (v is int) return v.toDouble();
      if (v is String) return double.tryParse(v);
      if (v is num) return v.toDouble();
      return null;
    }

    return ProductDetailModel(
      id: json['id'] is int ? json['id'] as int : int.tryParse('${json['id']}'),
      title: json['title']?.toString(),
      description: json['description']?.toString(),
      category: json['category']?.toString(),
      price: toDouble(json['price']),
      discountPercentage: toDouble(json['discountPercentage']),
      rating: toDouble(json['rating']),
      stock: json['stock'] is int ? json['stock'] as int : int.tryParse('${json['stock']}'),
      tags: json['tags'] != null ? List<String>.from(json['tags']) : <String>[],
      brand: json['brand']?.toString(),
      sku: json['sku']?.toString(),
      weight: json['weight'] is int ? json['weight'] as int : int.tryParse('${json['weight']}'),
      dimensions: json['dimensions'] != null ? Dimensions.fromJson(Map<String, dynamic>.from(json['dimensions'])) : null,
      warrantyInformation: json['warrantyInformation']?.toString(),
      shippingInformation: json['shippingInformation']?.toString(),
      availabilityStatus: json['availabilityStatus']?.toString(),
      reviews: json['reviews'] != null
          ? List<Map<String, dynamic>>.from(json['reviews']).map((e) => Reviews.fromJson(e)).toList()
          : <Reviews>[],
      returnPolicy: json['returnPolicy']?.toString(),
      minimumOrderQuantity: json['minimumOrderQuantity'] is int ? json['minimumOrderQuantity'] as int : int.tryParse('${json['minimumOrderQuantity']}'),
      meta: json['meta'] != null ? Meta.fromJson(Map<String, dynamic>.from(json['meta'])) : null,
      images: json['images'] != null ? List<String>.from(json['images']) : <String>[],
      thumbnail: json['thumbnail']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'category': category,
      'price': price,
      'discountPercentage': discountPercentage,
      'rating': rating,
      'stock': stock,
      'tags': tags,
      'brand': brand,
      'sku': sku,
      'weight': weight,
      'dimensions': dimensions?.toJson(),
      'warrantyInformation': warrantyInformation,
      'shippingInformation': shippingInformation,
      'availabilityStatus': availabilityStatus,
      'reviews': reviews.map((r) => r.toJson()).toList(),
      'returnPolicy': returnPolicy,
      'minimumOrderQuantity': minimumOrderQuantity,
      'meta': meta?.toJson(),
      'images': images,
      'thumbnail': thumbnail,
    };
  }
}

class Dimensions {
  double? width;
  double? height;
  double? depth;

  Dimensions({this.width, this.height, this.depth});

  factory Dimensions.fromJson(Map<String, dynamic>? json) {
    if (json == null) return Dimensions();
    double safeDouble(dynamic v) {
      if (v == null) return 0.0;
      if (v is double) return v;
      if (v is int) return v.toDouble();
      return double.tryParse(v.toString()) ?? 0.0;
    }

    return Dimensions(
      width: safeDouble(json['width']),
      height: safeDouble(json['height']),
      depth: safeDouble(json['depth']),
    );
  }

  Map<String, dynamic> toJson() => {
    'width': width,
    'height': height,
    'depth': depth,
  };
}

class Reviews {
  int? rating;
  String? comment;
  String? date;
  String? reviewerName;
  String? reviewerEmail;

  Reviews({this.rating, this.comment, this.date, this.reviewerName, this.reviewerEmail});

  factory Reviews.fromJson(Map<String, dynamic>? json) {
    if (json == null) return Reviews();
    return Reviews(
      rating: json['rating'] is int ? json['rating'] as int : (json['rating'] is num ? (json['rating'] as num).toInt() : int.tryParse('${json['rating']}')),
      comment: json['comment']?.toString(),
      date: json['date']?.toString(),
      reviewerName: json['reviewerName']?.toString(),
      reviewerEmail: json['reviewerEmail']?.toString(),
    );
  }

  Map<String, dynamic> toJson() => {
    'rating': rating,
    'comment': comment,
    'date': date,
    'reviewerName': reviewerName,
    'reviewerEmail': reviewerEmail,
  };
}

class Meta {
  String? createdAt;
  String? updatedAt;
  String? barcode;
  String? qrCode;

  Meta({this.createdAt, this.updatedAt, this.barcode, this.qrCode});

  factory Meta.fromJson(Map<String, dynamic>? json) {
    if (json == null) return Meta();
    return Meta(
      createdAt: json['createdAt']?.toString(),
      updatedAt: json['updatedAt']?.toString(),
      barcode: json['barcode']?.toString(),
      qrCode: json['qrCode']?.toString(),
    );
  }

  Map<String, dynamic> toJson() => {
    'createdAt': createdAt,
    'updatedAt': updatedAt,
    'barcode': barcode,
    'qrCode': qrCode,
  };
}
