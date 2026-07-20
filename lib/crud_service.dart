import 'package:cloud_firestore/cloud_firestore.dart';

class CrudService {
  final CollectionReference items =
      FirebaseFirestore.instance.collection('items');

  Future<void> addItem(String name, int quantity, {String? imageUrl}) {
    return items.add({
      'name': name,
      'quantity': quantity,
      'isFavorite': false,
      'imageUrl': imageUrl,
      'createdAt': Timestamp.now(),
    });
  }

  Stream<QuerySnapshot> getItems() {
    return items.orderBy('createdAt', descending: true).snapshots();
  }

  Future<void> updateItem(String id, String name, int quantity, {String? imageUrl}) {
    final data = {
      'name': name,
      'quantity': quantity,
    };
    if (imageUrl != null) {
      data['imageUrl'] = imageUrl;
    }
    return items.doc(id).update(data);
  }

  Future<void> toggleFavorite(String id, bool current) {
    return items.doc(id).update({'isFavorite': !current});
  }

  Future<void> deleteItem(String id) {
    return items.doc(id).delete();
  }
}
