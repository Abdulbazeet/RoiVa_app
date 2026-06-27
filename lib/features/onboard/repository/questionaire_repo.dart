import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:oviora/model/user_model.dart';

class QuestionaireRepository {
  final _auth = FirebaseAuth.instance;
  final _firestore = FirebaseFirestore.instance;

  Future<void> saveQuestionnaireData(List<String> symptoms) async {
    final user = _auth.currentUser;
    if (user == null) {
      throw Exception('No authenticated user found');
    }
    final userDoc = _firestore.collection('users').doc(user.uid);
    UserModel userModel = UserModel(
      uid: _auth.currentUser!.uid,
    ).copyWith(symptoms: symptoms);

    await userDoc.update(userModel.toMap(includeNulls: false));
  }
}

final questionaireRepositoryProvider = Provider<QuestionaireRepository>((ref) {
  return QuestionaireRepository();
});
