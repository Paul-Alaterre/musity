import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel{
  final String uid;
  final String pseudo;
  final String email;

  UserModel({
    required this.uid,
    required this.pseudo,
    required this.email
  });

  factory UserModel.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

    return UserModel(
      uid: doc.id,
      pseudo: data['pseudo'],
      email: data['email'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'pseudo': pseudo,
      'email': email
    };
  }
}