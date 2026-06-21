import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:musity/models/userModel.dart';
import 'package:musity/services/userService.dart';

class AuthService {
  String? _errorMessage;
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final User? _currentUser = FirebaseAuth.instance.currentUser;

  User? get currentUser => _currentUser;
  String? get errorMessage => _errorMessage;

  Future<User?> signUp(String email, String password, String pseudo) async {
    try {
      final credential = await _auth.createUserWithEmailAndPassword(
          email: email, password: password);
      final UserModel userModel = UserModel(uid: credential.user!.uid, pseudo : pseudo, email : email);
      final UserService userService = UserService();
      await userService.createUser(userModel);
      return credential.user;
    }
    on FirebaseAuthException catch (e) {
      _errorMessage = e.code;
      return null;
    }
    catch (e) {
    // attrape tout le reste : erreurs Firestore, etc.
    _errorMessage = e.toString();
    print('Erreur signUp : $e'); // pour voir l'erreur exacte dans la console
    return null;
    }
  }

  Future<User?> signIn(String email, String password) async {
    try {
      final credential = await _auth.signInWithEmailAndPassword(
          email: email, password: password);
      return credential.user;
    }
    on FirebaseAuthException catch (e) {
      _errorMessage = e.code;
      return null;
    }
  }

  Future<void> signOut() async {
    await _auth.signOut();
  }
}
