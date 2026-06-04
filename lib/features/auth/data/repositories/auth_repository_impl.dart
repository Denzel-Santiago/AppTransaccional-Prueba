import 'package:apptransaccional/features/auth/data/remote/firebase_auth_remote_datasource.dart';
import 'package:apptransaccional/features/auth/domain/entities/user_entity.dart';
import 'package:apptransaccional/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final FirebaseAuthRemoteDataSource _remoteDataSource;

  AuthRepositoryImpl(this._remoteDataSource);

  @override
  Future<UserEntity> login(String email, String password) async {
    try {
      final userCredential = await _remoteDataSource.login(email, password);
      final user = userCredential.user!;
      return UserEntity(
        uid: user.uid,
        name: user.displayName ?? '',
        email: user.email ?? '',
      );
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<UserEntity> register(String name, String email, String password) async {
    try {
      final userCredential = await _remoteDataSource.register(name, email, password);
      final user = userCredential.user!;
      return UserEntity(
        uid: user.uid,
        name: name,
        email: email,
      );
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> logout() async {
    await _remoteDataSource.logout();
  }
}
