import 'package:flutter/material.dart';
import '../../domain/usecases/login_usecase.dart';

class LoginViewModel extends ChangeNotifier {
  final LoginUseCase loginUseCase;

  LoginViewModel(this.loginUseCase);

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void _setError(String? value) {
    _errorMessage = value;
    notifyListeners();
  }

  Future<bool> login(String email, String password) async {
    if (email.isEmpty || password.isEmpty) {
      _setError('Email y contraseña son obligatorios');
      return false;
    }

    _setError(null);
    _setLoading(true);

    try {
      await loginUseCase.execute(email, password);
      _setLoading(false);
      return true;
    } catch (e) {
      _setError(_parseFirebaseError(e));
      _setLoading(false);
      return false;
    }
  }

  String _parseFirebaseError(dynamic e) {
    // Manejo básico de errores de Firebase
    final message = e.toString().toLowerCase();
    if (message.contains('user-not-found')) return 'Usuario no encontrado';
    if (message.contains('wrong-password')) return 'Contraseña incorrecta';
    if (message.contains('invalid-email')) return 'Email no válido';
    if (message.contains('user-disabled')) return 'Usuario deshabilitado';
    return 'Error al iniciar sesión: ${e.toString()}';
  }
}
