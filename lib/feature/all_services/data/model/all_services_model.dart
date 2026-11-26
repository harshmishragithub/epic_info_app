import 'package:epic_info_work/feature/all_services/domain/entities/all_services_entity.dart';

class AllServicesModel {
  final String? id;
  final String? title;
  final String? category;
  final String? price;
  final String? rating;
  final String? duration;
  final String? description;
  final bool? isFeatured;

  const AllServicesModel({
    this.id,
    this.title,
    this.category,
    this.price,
    this.rating,
    this.duration,
    this.description,
    this.isFeatured,
  });

  factory AllServicesModel.fromJson(Map<String, dynamic> json) {
    return AllServicesModel(
      id: json['id']?.toString(),
      title: json['title']?.toString(),
      category: json['category']?.toString(),
      price: json['price']?.toString(),
      rating: json['rating']?.toString(),
      duration: json['duration']?.toString(),
      description: json['description']?.toString(),
      isFeatured: json['isFeatured'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'category': category,
      'price': price,
      'rating': rating,
      'duration': duration,
      'description': description,
      'isFeatured': isFeatured,
    };
  }

  AllServicesEntity toEntity() {
    return AllServicesEntity(
      id: id,
      title: title,
      category: category,
      price: price,
      rating: rating,
      duration: duration,
      description: description,
      isFeatured: isFeatured,
    );
  }
}
