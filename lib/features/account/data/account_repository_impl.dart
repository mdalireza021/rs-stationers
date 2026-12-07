import '../../../core/error/failures.dart';
import '../../../core/network/api_client.dart';
import '../../../core/network/endpoints.dart';
import '../../auth/domain/entities/customer_form.dart';
import '../domain/entities/topic.dart';
import '../domain/repositories/account_repository.dart';

class AccountRepositoryImpl implements AccountRepository {
  const AccountRepositoryImpl(this._api);

  final ApiClient _api;

  @override
  Future<CustomerForm> getProfile() async =>
      CustomerForm((await _api.get(Endpoints.customerInfo)).object);

  @override
  Future<CustomerForm> updateProfile(
    CustomerForm form, {
    String? password,
  }) async {
    final response = await _api.post(
      Endpoints.customerInfo,
      data: form.toBody(password: password),
    );
    return CustomerForm(response.object);
  }

  @override
  Future<String> changePassword(String oldPassword, String newPassword) async {
    final response = await _api.post(
      Endpoints.changePassword,
      data: {
        'OldPassword': oldPassword,
        'NewPassword': newPassword,
        'ConfirmNewPassword': newPassword,
      },
    );
    final token = response.object['Token'];
    if (token is String && token.isNotEmpty) return token;
    throw const UnknownFailure(
      'Your password changed. Please sign in with the new one.',
    );
  }

  @override
  Future<List<Topic>> getTopics() async {
    final response = await _api.get(Endpoints.topics, anonymous: true);
    return response.list.map(Topic.fromJson).toList();
  }

  @override
  Future<Topic> getTopic(String seName) async {
    final response = await _api.get(Endpoints.topic(seName), anonymous: true);
    return Topic.fromJson(response.object);
  }
}
