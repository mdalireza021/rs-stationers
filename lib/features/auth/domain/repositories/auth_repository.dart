import '../entities/customer_form.dart';

/// Methods throw a `Failure` when they cannot complete.
abstract interface class AuthRepository {
  /// Returns the customer token.
  Future<String> login(String email, String password);

  Future<CustomerForm> getRegisterForm();

  /// Returns the new customer's token.
  Future<String> register(CustomerForm form, String password);

  Future<void> logout();

  /// Returns the server's message.
  Future<String> recoverPassword(String email);
}
