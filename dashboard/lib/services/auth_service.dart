import 'package:flutter/foundation.dart';
// import 'package:firebase_auth/firebase_auth.dart';

import '../models/models.dart';

/// Authentication service for IndigoSystems.health
class AuthService with ChangeNotifier {
  UserModel? _currentUser;
  // final FirebaseAuth _auth = FirebaseAuth.instance;

  UserModel? get currentUser => _currentUser;
  bool get isAuthenticated => _currentUser != null;

  AuthService() {
    // Listen to auth state changes
    // _auth.authStateChanges().listen(_onAuthStateChanged);
  }

  // void _onAuthStateChanged(User? firebaseUser) {
  //   if (firebaseUser != null) {
  //     // Load user data from Firestore
  //     _loadUserData(firebaseUser.uid);
  //   } else {
  //     _currentUser = null;
  //     notifyListeners();
  //   }
  // }

  /// Sign in with email and password
  Future<bool> signIn(String email, String password) async {
    try {
      // Mock authentication for development
      // Replace with actual Firebase auth:
      // final credential = await _auth.signInWithEmailAndPassword(
      //   email: email,
      //   password: password,
      // );
      
      // Mock user data
      _currentUser = UserModel(
        uid: 'p0001',
        email: email,
        role: email.contains('partner') ? 'Partner' : 'Architect',
        displayName: email.split('@')[0],
      );
      
      notifyListeners();
      return true;
    } catch (e) {
      debugPrint('Sign in error: $e');
      return false;
    }
  }

  /// Sign out
  Future<void> signOut() async {
    try {
      // await _auth.signOut();
      _currentUser = null;
      notifyListeners();
    } catch (e) {
      debugPrint('Sign out error: $e');
    }
  }

  /// Register new user
  Future<bool> register(String email, String password, String role) async {
    try {
      // Mock registration for development
      // Replace with actual Firebase auth and Firestore user creation
      
      _currentUser = UserModel(
        uid: DateTime.now().millisecondsSinceEpoch.toString(),
        email: email,
        role: role,
        displayName: email.split('@')[0],
      );
      
      notifyListeners();
      return true;
    } catch (e) {
      debugPrint('Registration error: $e');
      return false;
    }
  }

  // Future<void> _loadUserData(String uid) async {
  //   // Load user data from Firestore
  //   // final doc = await FirebaseFirestore.instance.collection('users').doc(uid).get();
  //   // _currentUser = UserModel.fromJson(doc.data()!);
  //   notifyListeners();
  // }
}
