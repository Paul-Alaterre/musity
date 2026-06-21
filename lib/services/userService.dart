import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:musity/models/userModel.dart';

class UserService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> createUser(UserModel userModel) async {
    await _firestore
        .collection('establishments')
        .doc(userModel.uid)
        .set(userModel.toMap());
  }

  Future<void> updatePseudo(String uid, String nouveauPseudo) async {
    await _firestore
        .collection('establishments')
        .doc(uid)
        .update({'pseudo': nouveauPseudo});
  }

  Future<void> updateEmail(String uid, String nouvelEmail) async {
    await _firestore
        .collection('establishments')
        .doc(uid)
        .update({'email': nouvelEmail});
  }

  Future<UserModel?> getUser(String uid) async {
    final doc = await _firestore.collection('establishments').doc(uid).get();

    if (!doc.exists) {
      return null;
    }
    return UserModel.fromFirestore(doc);
  }
}