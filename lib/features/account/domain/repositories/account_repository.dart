import '../../../auth/domain/entities/customer_form.dart';
import '../entities/topic.dart';

/// Methods throw a `Failure` when they cannot complete.
abstract interface class AccountRepository {
  Future<CustomerForm> getProfile();

  /// [password] is needed only when the email changes.
  Future<CustomerForm> updateProfile(CustomerForm form, {String? password});

  /// Returns the new token; every older one stops working.
  Future<String> changePassword(String oldPassword, String newPassword);

  Future<List<Topic>> getTopics();

  Future<Topic> getTopic(String seName);
}
