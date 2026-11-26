class BookingModel {
  final String? id;
  final String? title;
  final String? category;
  final String? date;
  final String? time;
  final String? price;
  final String? address;
  final String? notes;
  final String? status;

  const BookingModel({
    this.id,
    this.title,
    this.category,
    this.date,
    this.time,
    this.price,
    this.address,
    this.notes,
    this.status,
  });

  factory BookingModel.fromJson(Map<String, dynamic> json) {
    return BookingModel(
      id: json['id']?.toString(),
      title: json['title']?.toString(),
      category: json['category']?.toString(),
      date: json['date']?.toString(),
      time: json['time']?.toString(),
      price: json['price']?.toString(),
      address: json['address']?.toString(),
      notes: json['notes']?.toString(),
      status: json['status']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'title': title,
      'category': category,
      'date': date,
      'time': time,
      'price': price,
      'address': address,
      'notes': notes,
      'status': status,
    };
  }
}
