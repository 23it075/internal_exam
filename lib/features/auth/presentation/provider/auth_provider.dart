import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../../data/auth_service.dart';

class AuthProvider with ChangeNotifier {
  final AuthService _authService = AuthService();
  User? _user;
  bool _isLoading = false;
  String? _errorMessage;
  bool _isFirebaseAvailable = true;

  User? get user => _user;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  AuthProvider() {
    try {
      _authService.user.listen((user) {
        _user = user;
        notifyListeners();
      });
    } catch (e) {
      _isFirebaseAvailable = false;
      debugPrint("AuthService Stream failed: $e");
    }
  }

  Future<void> signUp(String email, String password) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      if (!_isFirebaseAvailable) {
        // Mock success for UI testing
        await Future.delayed(const Duration(seconds: 1));
        return;
      }
      await _authService.signUp(email, password);
    } on FirebaseAuthException catch (e) {
      _errorMessage = e.message;
    } catch (e) {
      _errorMessage = "An unexpected error occurred.";
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> signIn(String email, String password) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      if (!_isFirebaseAvailable) {
        // Mock success for UI testing
        await Future.delayed(const Duration(seconds: 1));
        // We can't easily mock User without Firebase, but we can bypass the check
        return;
      }
      await _authService.signIn(email, password);
    } on FirebaseAuthException catch (e) {
      _errorMessage = e.message;
    } catch (e) {
      _errorMessage = "An unexpected error occurred.";
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> signOut() async {
    _isLoading = true;
    notifyListeners();
    await _authService.signOut();
    _isLoading = false;
    notifyListeners();
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
