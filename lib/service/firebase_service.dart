import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:netfood_app/model/shopping_list.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> _userLists(String uid) =>
      _db.collection('users').doc(uid).collection('listas');

  Stream<List<ShoppingList>> streamLists(String uid) {
    return _userLists(uid)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snap) => snap.docs
            .map((d) => ShoppingList.fromMap(d.id, d.data()))
            .toList());
  }

  Future<void> createList(ShoppingList list) async {
    await _userLists(list.userId).add(list.toMap());
  }

  Future<void> updateList(ShoppingList list) async {
    await _userLists(list.userId).doc(list.id).update(list.toMap());
  }

  Future<void> deleteList(String uid, String listId) async {
    await _userLists(uid).doc(listId).delete();
  }
}
