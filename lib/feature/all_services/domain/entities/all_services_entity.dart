import 'package:equatable/equatable.dart';

class AllServicesEntity extends Equatable {
  final String? id;
  final String? title;
  final String? category;
  final String? price;
  final String? rating;
  final String? duration;
  final String? description;
  final bool? isFeatured;

  const AllServicesEntity({
    this.id,
    this.title,
    this.category,
    this.price,
    this.rating,
    this.duration,
    this.description,
    this.isFeatured,
  });

  AllServicesEntity copyWith({
    String? id,
    String? title,
    String? category,
    String? price,
    String? rating,
    String? duration,
    String? description,
    bool? isFeatured,
  }) {
    return AllServicesEntity(
      id: id ?? this.id,
      title: title ?? this.title,
      category: category ?? this.category,
      price: price ?? this.price,
      rating: rating ?? this.rating,
      duration: duration ?? this.duration,
      description: description ?? this.description,
      isFeatured: isFeatured ?? this.isFeatured,
    );
  }

  @override
  List<Object?> get props => [
        id,
        title,
        category,
        price,
        rating,
        duration,
        description,
        isFeatured,
      ];
}
