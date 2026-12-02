import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:material_ui/material_ui.dart';

class ServiceItem {
  final String id;
  final String title;
  final String description;
  final String iconName;

  ServiceItem({
    required this.id,
    required this.title,
    required this.description,
    required this.iconName,
  });

  factory ServiceItem.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return ServiceItem(
      id: doc.id,
      title: data['title'] ?? '',
      description: data['description'] ?? '',
      iconName: data['iconName'] ?? 'build',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'iconName': iconName,
      'updatedAt': FieldValue.serverTimestamp(),
    };
  }

  static const Map<String, IconData> availableIcons = {
    'build': Icons.build_rounded,
    'cleaning': Icons.cleaning_services_rounded,
    'electrical': Icons.electrical_services_rounded,
    'plumbing': Icons.plumbing_rounded,
    'design': Icons.design_services_rounded,
    'delivery': Icons.local_shipping_rounded,
    'support': Icons.support_agent_rounded,
    'security': Icons.security_rounded,
  };

  static IconData getIconData(String name) {
    return availableIcons[name] ?? Icons.miscellaneous_services_rounded;
  }
}
