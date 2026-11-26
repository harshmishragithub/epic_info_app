import 'package:flutter/material.dart';

IconData iconForCategory(String? category) {
  switch (category) {
    case 'Cleaning':
      return Icons.cleaning_services_outlined;
    case 'Plumbing':
      return Icons.plumbing_outlined;
    case 'Electrical':
      return Icons.electrical_services_outlined;
    case 'Painting':
      return Icons.format_paint_outlined;
    case 'AC Repair':
      return Icons.ac_unit_outlined;
    case 'Laundry':
      return Icons.local_laundry_service_outlined;
    case 'Carpentry':
      return Icons.carpenter_outlined;
    case 'Pest Control':
      return Icons.pest_control_outlined;
    default:
      return Icons.home_repair_service_outlined;
  }
}
