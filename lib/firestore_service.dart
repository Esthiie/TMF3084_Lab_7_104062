import 'package:cloud_firestore/cloud_firestore.dart';

import 'service_item.dart';

class FirestoreService {
  final CollectionReference _servicesRef = FirebaseFirestore.instance
      .collection('services');

  Future<void> addService({
    required String title,
    required String description,
    required String iconName,
  }) async {
    await _servicesRef.add({
      'title': title.trim(),
      'description': description.trim(),
      'iconName': iconName,
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  Stream<List<ServiceItem>> getServicesStream() {
    return _servicesRef
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => ServiceItem.fromFirestore(doc))
              .toList(),
        );
  }

  Future<void> updateService(ServiceItem service) async {
    await _servicesRef.doc(service.id).update(service.toMap());
  }

  Future<void> deleteService(String id) async {
    await _servicesRef.doc(id).delete();
  }
}
