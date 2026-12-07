import '../entities/customer_form.dart';
import '../repositories/auth_repository.dart';

/// Signing in keeps the token. The server moves the guest cart and wishlist
/// into the account, because the device id is the same.
class SignIn {
  const SignIn(this._repository, this._saveToken);

  final AuthRepository _repository;
  final Future<void> Function(String token) _saveToken;

  Future<void> call(String email, String password) async =>
      _saveToken(await _repository.login(email.trim(), password));
}

class Register {
  const Register(this._repository, this._saveToken);

  final AuthRepository _repository;
  final Future<void> Function(String token) _saveToken;

  Future<void> call(CustomerForm form, String password) async =>
      _saveToken(await _repository.register(form, password));
}

class SignOut {
  const SignOut(this._repository, this._clearToken);

  final AuthRepository _repository;
  final Future<void> Function() _clearToken;

  Future<void> call() async {
    try {
      await _repository.logout();
    } catch (_) {
      // Signing out on this device must always work, even offline.
    }
    await _clearToken();
  }
}
