import '../../../core/error/failures.dart';
import '../../../core/network/api_client.dart';
import '../domain/entities/customer_form.dart';
import '../domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  const AuthRepositoryImpl(this._api);

  final ApiClient _api;

  static String _token(ApiResponse response) {
    final token = response.object['Token'];
    if (token is String && token.isNotEmpty) return token;
    throw const UnknownFailure('Sign in did not complete. Please try again.');
  }

  @override
  Future<String> login(String email, String password) async => _token(
    await _api.post(
      '/customer/login',
      anonymous: true,
      // Every property must be present, even the unused ones.
      data: {
        'Phone': null,
        'Otp': null,
        'ChoosenEmail': null,
        'Email': email,
        'PhoneEnabled': false,
        'Password': password,
        'RememberMe': false,
      },
    ),
  );

  @override
  Future<CustomerForm> getRegisterForm() async {
    final response = await _api.get('/customer/register', anonymous: true);
    return CustomerForm(response.object);
  }

  @override
  Future<String> register(CustomerForm form, String password) async => _token(
    await _api.post(
      '/customer/register',
      anonymous: true,
      data: form.toBody(password: password),
    ),
  );

  @override
  Future<void> logout() async {
    await _api.get('/customer/logout');
  }

  @override
  Future<String> recoverPassword(String email) async {
    final response = await _api.post(
      '/customer/passwordrecovery',
      anonymous: true,
      data: {'Email': email},
    );
    return response.message;
  }
}
