// lib/services/auth_service.dart

import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Stream to monitor user authentication status changes
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  // Get the currently logged-in user
  User? get currentUser => _auth.currentUser;

  // --- New User Registration Function (Role 'school') ---
  Future<String?> registerUser({
    required String schoolName,
    required String address,
    required String npsn,
    // totalStudents parameter removed here as it will be initialized to 0
    // required int totalStudents,
    required String email,
    required String password,
    required String province, // Added province parameter
    required String schoolLevel, // Added schoolLevel parameter
  }) async {
    print('DEBUG (AuthService): Starting registration for email: $email');
    try {
      // 1. Create a new user with email and password in Firebase Authentication
      UserCredential userCredential =
          await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      // Ensure user is not null after registration
      if (userCredential.user == null) {
        print(
            'DEBUG (AuthService): Failed to create user, userCredential.user is null.');
        return 'Failed to create user. Please try again.';
      }

      print(
          'DEBUG (AuthService): Auth user created. UID: ${userCredential.user!.uid}');

      // 2. Save additional user data (school profile) in Firestore
      // UID from Firebase Auth will be the Document ID in the 'users' collection
      await _firestore.collection('users').doc(userCredential.user!.uid).set({
        'uid': userCredential.user!.uid, // Save UID also in the document
        'nama_sekolah': schoolName,
        'alamat': address,
        'npsn': npsn,
        'jumlah_siswa': 0, // <<< SET TO 0 BY DEFAULT AT REGISTRATION
        'email': email,
        'role': 'school',
        'is_verified': false,
        'created_at': FieldValue.serverTimestamp(),
        'updated_at': FieldValue.serverTimestamp(),
        'profile_image_url': null,
        'province': province, // <<< ADDED PROVINCE FIELD HERE
        'schoolLevel': schoolLevel, // <<< ADDED SCHOOL_LEVEL FIELD HERE
        // <<< ADD THESE FIELDS FOR INITIAL REPORT STATUS >>>
        'reported_students_today': 0,
        'school_has_completed_daily_report': false,
        // 'last_daily_report_submitted_at': null, // Optional: if initial timestamp is needed
      });

      print(
          'DEBUG (AuthService): Firestore user document successfully created.');
      return null; // Return null indicates successful registration
    } on FirebaseAuthException catch (e) {
      print(
          'DEBUG (AuthService): Registration FAILED (FirebaseAuthException). Code: ${e.code}, Message: ${e.message}');
      switch (e.code) {
        case 'email-already-in-use':
          return 'Email is already in use by another account. Please use a different email.';
        case 'weak-password':
          return 'Password is too weak. Password must be at least 6 characters.';
        case 'invalid-email':
          return 'Invalid email format.';
        case 'operation-not-allowed':
          return 'Email/password registration is not enabled. Please contact admin.';
        default:
          return 'Authentication error: ${e.message}. Code: ${e.code}';
      }
    } catch (e) {
      print('DEBUG (AuthService): An unexpected error occurred: $e');
      return 'An unexpected error occurred: $e';
    }
  }

  // --- User Login Function ---
  Future<String?> signIn({
    required String email,
    required String password,
  }) async {
    print('DEBUG (AuthService): Starting signIn process for email: $email');
    try {
      UserCredential userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      print(
          'DEBUG (AuthService): signIn SUCCESS. UID: ${userCredential.user?.uid}');
      return null; // Return null indicates successful login
    } on FirebaseAuthException catch (e) {
      print(
          'DEBUG (AuthService): signIn FAILED (FirebaseAuthException). Code: ${e.code}, Message: ${e.message}');
      switch (e.code) {
        case 'user-not-found':
          return 'User not found for that email.';
        case 'wrong-password':
          return 'Incorrect password. Please try again.';
        case 'invalid-email':
          return 'Invalid email format.';
        case 'user-disabled':
          return 'This user account has been disabled.';
        case 'network-request-failed':
          return 'No internet connection. Please check your connection.';
        case 'too-many-requests':
          return 'Too many login attempts. Please try again later.';
        case 'operation-not-allowed':
          return 'Email/password login is not enabled. Please contact admin.';
        default:
          return 'Login error: ${e.message}. Code: ${e.code}';
      }
    } catch (e) {
      print('DEBUG (AuthService): signIn FAILED (General Error). Error: $e');
      return 'An unexpected error occurred: $e';
    }
  }

  // --- User Logout Function ---
  Future<void> signOut() async {
    print('DEBUG (AuthService): Starting signOut process...');
    try {
      await _auth.signOut();
      print('DEBUG (AuthService): signOut SUCCESS.');
    } catch (e) {
      print('DEBUG (AuthService): signOut FAILED with error: $e');
    }
  }

  // --- Function to Get User Role from Firestore ---
  Future<String?> getUserRole(String uid) async {
    print('DEBUG (AuthService): Fetching role for UID: $uid');
    try {
      DocumentSnapshot userDoc = await _firestore
          .collection('users')
          .doc(uid)
          .get()
          .timeout(const Duration(seconds: 10));

      if (userDoc.exists) {
        final role = userDoc.get('role') as String?;
        print('DEBUG (AuthService): Role found: $role');
        return role;
      }
      print('DEBUG (AuthService): User document NOT found for UID: $uid');
      return null;
    } on FirebaseException catch (e) {
      print(
          'DEBUG (AuthService): FirebaseException while getting role: ${e.code} - ${e.message}');
      return null;
    } catch (e) {
      print('DEBUG (AuthService): General error while getting user role: $e');
      return null;
    }
  }

  // --- Function to Get User Details from Firestore ---
  Future<Map<String, dynamic>?> getUserDetails(String uid) async {
    print('DEBUG (AuthService): Fetching user details for UID: $uid');
    try {
      DocumentSnapshot userDoc = await _firestore
          .collection('users')
          .doc(uid)
          .get()
          .timeout(const Duration(seconds: 10));
      if (userDoc.exists) {
        final data = userDoc.data() as Map<String, dynamic>?;
        print('DEBUG (AuthService): User details found.');
        return data;
      }
      print(
          'DEBUG (AuthService): User details document NOT found for UID: $uid');
      return null;
    } on FirebaseException catch (e) {
      print(
          'DEBUG (AuthService): FirebaseException while getting details: ${e.code} - ${e.message}');
      return null;
    } catch (e) {
      print(
          'DEBUG (AuthService): General error while getting user details: $e');
      return null;
    }
  }
}
