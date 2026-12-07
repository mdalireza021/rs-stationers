import '../repositories/account_repository.dart';

/// Changes the password and keeps this device signed in with the new token.
class ChangePassword {
  const ChangePassword(this._repository, this._saveToken);

  final AccountRepository _repository;
  final Future<void> Function(String token) _saveToken;

  Future<void> call(String oldPassword, String newPassword) async =>
      _saveToken(await _repository.changePassword(oldPassword, newPassword));
}
