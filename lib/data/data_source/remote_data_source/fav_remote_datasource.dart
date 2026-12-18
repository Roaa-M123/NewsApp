import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import '../../models/news_models/get_news_model.dart';

class FavoritesRemoteDataSource {
  FavoritesRemoteDataSource({FirebaseFirestore? firestore, FirebaseAuth? auth})
      : _firestore = firestore ?? FirebaseFirestore.instance,
        _auth = auth ?? FirebaseAuth.instance;

  final FirebaseFirestore _firestore;
  final FirebaseAuth _auth;

  DocumentReference<Map<String, dynamic>>? get _userDoc {
    final uid = _auth.currentUser?.uid;
    return uid == null ? null : _firestore.collection('users').doc(uid);
  }

  Future<List<NewsArticleModel>> getFavorites() async {
    final doc = _userDoc;
    if (doc == null) return [];
    try {
      final snapshot = await doc.get();
      final items = snapshot.data()?['favorites'] as List<dynamic>? ?? [];
      return items
          .map((item) => NewsArticleModel.fromJson(item as Map<String, dynamic>))
          .toList();
    } on FirebaseException catch (exception) {
      debugPrint('Favorites load failed: ${exception.code}');
      return [];
    }
  }

  Future<void> saveFavorites(List<NewsArticleModel> favorites) async {
    final doc = _userDoc;
    if (doc == null) return;
    try {
      await doc.set({
        'favorites': favorites.map((article) => article.toJson()).toList(),
      });
    } on FirebaseException catch (exception) {
      debugPrint('Favorites save failed: ${exception.code}');
    }
  }
}
