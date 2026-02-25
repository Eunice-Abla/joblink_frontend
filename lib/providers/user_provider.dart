import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_model.dart';
import '../services/api_service.dart';
import '../data/mock_data.dart';

class UserProvider with ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final ApiService _apiService = ApiService();
  UserModel? _user;
  bool _isLoading = false;

  UserModel? get user => _user;
  bool get isLoading => _isLoading;

  UserProvider() {
    _init();
  }

  Future<void> _init() async {
    _auth.idTokenChanges().listen((User? firebaseUser) async {
      if (firebaseUser == null) {
        _user = null; // No more default mock user here
        _apiService.setToken('');
        notifyListeners();
      } else {
        final token = await firebaseUser.getIdToken();
        _apiService.setToken(token ?? '');
        await fetchProfile();
      }
    });

    // Initial check (non-blocking)
    if (_auth.currentUser != null) {
      final token = await _auth.currentUser!.getIdToken();
      _apiService.setToken(token ?? '');
      fetchProfile();
    } else {
      _user = null;
      notifyListeners();
    }
  }

  Future<void> fetchProfile() async {
    _isLoading = true;
    notifyListeners();
    try {
      final response = await _apiService.get("/users/profile");
      if (response.statusCode == 200) {
        _user = UserModel.fromJson(jsonDecode(response.body));
      } else if (response.statusCode == 404) {
        // User not found in Spring Boot but authenticated in Firebase
        // Try to sync/register them now
        final firebaseUser = _auth.currentUser;
        if (firebaseUser != null) {
          final syncResponse = await _apiService.post("/auth/login", {
            "id": firebaseUser.uid,
            "email": firebaseUser.email,
            "name": firebaseUser.displayName ?? "Utilisateur",
          });
          if (syncResponse.statusCode == 200) {
            _user = UserModel.fromJson(jsonDecode(syncResponse.body));
          } else {
            _fallbackToFirebaseUser();
          }
        } else {
          _fallbackToFirebaseUser();
        }
      } else {
        _fallbackToFirebaseUser();
      }
    } catch (e) {
      print("UserProvider Error: $e.");
      _fallbackToFirebaseUser();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void _fallbackToFirebaseUser() {
    final firebaseUser = _auth.currentUser;
    if (firebaseUser != null) {
      _user = UserModel(
        id: firebaseUser.uid,
        name: firebaseUser.displayName ?? "Utilisateur",
        email: firebaseUser.email ?? "",
        cvUrl: "",
        skills: [],
        experiences: [],
        education: [],
        preferences: [],
      );
    } else {
      _user = null;
    }
  }

  Future<String?> signIn(String email, String password) async {
    _isLoading = true;
    notifyListeners();
    try {
      await _auth.signInWithEmailAndPassword(email: email, password: password);
      _isLoading = false;
      notifyListeners();
      return null;
    } on FirebaseAuthException catch (e) {
      _isLoading = false;
      notifyListeners();
      return e.message;
    } catch (e) {
      print("Login Error: $e.");
      _isLoading = false;
      notifyListeners();
      return "Erreur de connexion";
    }
  }

  Future<String?> signUp(String email, String password, String name) async {
    _isLoading = true;
    notifyListeners();
    try {
      final userCredential = await _auth.createUserWithEmailAndPassword(email: email, password: password);
      await userCredential.user?.updateDisplayName(name);
      
      // Notify Spring Boot about the new user (optional, can be done on first login)
      await _apiService.post("/auth/register", {
        "email": email,
        "name": name,
        "id": userCredential.user?.uid,
      });

      _isLoading = false;
      notifyListeners();
      return null;
    } on FirebaseAuthException catch (e) {
      _isLoading = false;
      notifyListeners();
      return e.message;
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      return "Erreur d'inscription.";
    }
  }

  Future<void> signOut() async {
    await _auth.signOut();
    _user = null;
    _apiService.setToken('');
    notifyListeners();
  }

  Future<String?> updateProfile(UserModel updatedUser) async {
    _isLoading = true;
    notifyListeners();
    try {
      final response = await _apiService.put("/users/profile", updatedUser.toJson());
      if (response.statusCode == 200) {
        _user = updatedUser;
        _isLoading = false;
        notifyListeners();
        return null;
      }
      return "Erreur lors de la mise à jour (Backend).";
    } catch (e) {
      // For local development, update state even if API fails
      _user = updatedUser;
      _isLoading = false;
      notifyListeners();
      return null;
    }
  }

  // Helper methods for list updates
  Future<void> addSkill(String skill) async {
    if (_user == null || _user!.skills.contains(skill)) return;
    final updatedSkills = List<String>.from(_user!.skills)..add(skill);
    await updateProfile(_user!.copyWith(skills: updatedSkills));
  }

  Future<void> removeSkill(String skill) async {
    if (_user == null) return;
    final updatedSkills = List<String>.from(_user!.skills)..remove(skill);
    await updateProfile(_user!.copyWith(skills: updatedSkills));
  }

  Future<void> addExperience(Map<String, String> experience) async {
    if (_user == null) return;
    final updatedExperiences = List<Map<String, String>>.from(_user!.experiences)..add(experience);
    await updateProfile(_user!.copyWith(experiences: updatedExperiences));
  }

  Future<void> removeExperience(int index) async {
    if (_user == null || index < 0 || index >= _user!.experiences.length) return;
    final updatedExperiences = List<Map<String, String>>.from(_user!.experiences)..removeAt(index);
    await updateProfile(_user!.copyWith(experiences: updatedExperiences));
  }

  Future<void> addEducation(Map<String, String> edu) async {
    if (_user == null) return;
    final updatedEducation = List<Map<String, String>>.from(_user!.education)..add(edu);
    await updateProfile(_user!.copyWith(education: updatedEducation));
  }

  Future<void> removeEducation(int index) async {
    if (_user == null || index < 0 || index >= _user!.education.length) return;
    final updatedEducation = List<Map<String, String>>.from(_user!.education)..removeAt(index);
    await updateProfile(_user!.copyWith(education: updatedEducation));
  }

  Future<void> addPreference(String preference) async {
    if (_user == null || _user!.preferences.contains(preference)) return;
    final updatedPrefs = List<String>.from(_user!.preferences)..add(preference);
    await updateProfile(_user!.copyWith(preferences: updatedPrefs));
  }

  Future<void> removePreference(String preference) async {
    if (_user == null) return;
    final updatedPrefs = List<String>.from(_user!.preferences)..remove(preference);
    await updateProfile(_user!.copyWith(preferences: updatedPrefs));
  }
}
