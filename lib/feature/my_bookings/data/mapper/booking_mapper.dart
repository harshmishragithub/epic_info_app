import '../../domain/entities/booking_entity.dart';
import '../model/booking_model.dart';

class BookingMapper {
  const BookingMapper._();

  static BookingEntity toEntity(BookingModel model) {
    return BookingEntity(
      id: model.id,
      title: model.title ?? '',
      category: model.category ?? '',
      date: model.date ?? '',
      time: model.time ?? '',
      price: model.price ?? '',
      address: model.address ?? '',
      notes: model.notes ?? '',
      status: model.status ?? 'Upcoming',
    );
  }

  static BookingModel toModel(BookingEntity entity) {
    return BookingModel(
      id: entity.id,
      title: entity.title,
      category: entity.category,
      date: entity.date,
      time: entity.time,
      price: entity.price,
      address: entity.address,
      notes: entity.notes,
      status: entity.status,
    );
  }

  static List<BookingEntity> toEntityList(List<BookingModel> models) {
    return models.map(toEntity).toList();
  }
}
