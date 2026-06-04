import 'package:flutter/material.dart';
import '../../domain/usecases/register_usecase.dart';

class RegisterViewModel extends ChangeNotifier {
  final RegisterUseCase registerUseCase;

  RegisterViewModel(this.registerUseCase);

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

  Future<bool> register(String name, String email, String password) async {
    if (name.isEmpty) {
      _setError('El nombre es obligatorio');
      return false;
    }
    if (email.isEmpty || !email.contains('@')) {
      _setError('Ingresa un email válido');
      return false;
    }
    if (password.length < 6) {
      _setError('La contraseña debe tener al menos 6 caracteres');
      return false;
    }

    _setError(null);
    _setLoading(true);

    try {
      await registerUseCase.execute(name, email, password);
      _setLoading(false);
      return true;
    } catch (e) {
      _setError(_parseFirebaseError(e));
      _setLoading(false);
      return false;
    }
  }

  String _parseFirebaseError(dynamic e) {
    final message = e.toString().toLowerCase();
    if (message.contains('email-already-in-use')) return 'El email ya está en uso';
    if (message.contains('weak-password')) return 'La contraseña es muy débil';
    if (message.contains('invalid-email')) return 'Email no válido';
    return 'Error al registrarse: ${e.toString()}';
  }
}
