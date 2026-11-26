import 'package:equatable/equatable.dart';

class BookingEntity extends Equatable {
  final String? id;
  final String title;
  final String category;
  final String date;
  final String time;
  final String price;
  final String address;
  final String notes;
  final String status;

  const BookingEntity({
    this.id,
    required this.title,
    required this.category,
    required this.date,
    required this.time,
    required this.price,
    this.address = '',
    this.notes = '',
    this.status = 'Upcoming',
  });

  BookingEntity copyWith({
    String? id,
    String? title,
    String? category,
    String? date,
    String? time,
    String? price,
    String? address,
    String? notes,
    String? status,
  }) {
    return BookingEntity(
      id: id ?? this.id,
      title: title ?? this.title,
      category: category ?? this.category,
      date: date ?? this.date,
      time: time ?? this.time,
      price: price ?? this.price,
      address: address ?? this.address,
      notes: notes ?? this.notes,
      status: status ?? this.status,
    );
  }

  @override
  List<Object?> get props => [
        id,
        title,
        category,
        date,
        time,
        price,
        address,
        notes,
        status,
      ];
}
