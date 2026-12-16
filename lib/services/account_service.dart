import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

class AccountService extends ChangeNotifier {
  AccountService(this._auth, this._firestore) {
    _authSubscription = _auth.authStateChanges().listen(_watchProfile);
  }

  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;
  late final StreamSubscription<User?> _authSubscription;
  StreamSubscription<DocumentSnapshot<Map<String, dynamic>>>?
      _profileSubscription;
  User? _user;
  bool _isAdmin = false;
  bool _profileReady = false;
  bool _profileError = false;
  bool _initialized = false;
  int _profileGeneration = 0;
  final Map<String, Future<void>> _creatingProfiles = {};

  String? get userId => _user?.uid;
  String? get email => _user?.email;
  bool get isAdmin => _isAdmin;
  bool get initialized => _initialized;
  bool get profileReady => _profileReady;
  bool get profileError => _profileError;

  Future<void> signIn(String email, String password) async {
    await _auth.signInWithEmailAndPassword(email: email, password: password);
  }

  Future<void> register(String email, String password) async {
    final credential = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    final uid = credential.user!.uid;
    try {
      await _ensureProfile(_firestore.collection('users').doc(uid));
    } on FirebaseException {
      if (userId == uid) _setProfileError(_profileGeneration);
    }
  }

  Future<void> signOut() => _auth.signOut();

  void retryProfile() => _watchProfile(_auth.currentUser);

  void _watchProfile(User? user) {
    final generation = ++_profileGeneration;
    unawaited(_profileSubscription?.cancel());
    _user = user;
    _isAdmin = false;
    _profileReady = false;
    _profileError = false;
    _initialized = true;
    notifyListeners();
    if (user == null) return;

    final profile = _firestore.collection('users').doc(user.uid);
    _profileSubscription =
        profile.snapshots(includeMetadataChanges: true).listen(
      (snapshot) async {
        if (generation != _profileGeneration || snapshot.metadata.isFromCache) {
          return;
        }
        if (snapshot.exists && !snapshot.metadata.hasPendingWrites) {
          _isAdmin = snapshot.data()?['isAdmin'] == true;
          _profileReady = true;
          _profileError = false;
          notifyListeners();
        } else if (!snapshot.exists) {
          _isAdmin = false;
          _profileReady = false;
          notifyListeners();
          try {
            await _ensureProfile(profile);
          } on FirebaseException {
            _setProfileError(generation);
          }
        }
      },
      onError: (Object _) => _setProfileError(generation),
    );
  }

  Future<void> _ensureProfile(DocumentReference<Map<String, dynamic>> profile) {
    return _creatingProfiles.putIfAbsent(
      profile.id,
      () => _firestore.runTransaction<void>((transaction) async {
        // Concurrent sign-ins must preserve an existing admin flag.
        if (!(await transaction.get(profile)).exists) {
          transaction.set(profile, {
            'isAdmin': false,
            'createdAt': FieldValue.serverTimestamp(),
          });
        }
      }).whenComplete(() {
        _creatingProfiles.remove(profile.id);
      }),
    );
  }

  void _setProfileError(int generation) {
    if (generation != _profileGeneration) return;
    _isAdmin = false;
    _profileReady = false;
    _profileError = true;
    notifyListeners();
  }

  @override
  void dispose() {
    _profileGeneration++;
    _user = null;
    unawaited(_authSubscription.cancel());
    unawaited(_profileSubscription?.cancel());
    super.dispose();
  }
}
