import '../../../auth/domain/entities/customer_form.dart';
import '../entities/topic.dart';

/// Methods throw a `Failure` when they cannot complete.
abstract interface class AccountRepository {
  Future<CustomerForm> getProfile();

  /// [password] is needed only when the email changes.
  Future<CustomerForm> updateProfile(CustomerForm form, {String? password});

  /// Returns the new token; every older one stops working.
  Future<String> changePassword(String oldPassword, String newPassword);

  /// Replaces the avatar with one picture. Returns its new URL.
  Future<String?> uploadAvatar(
    List<int> bytes, {
    required String filename,
    required String contentType,
  });

  /// Returns null: the customer has no avatar afterwards.
  Future<void> deleteAvatar();

  Future<List<Topic>> getTopics();

  Future<Topic> getTopic(String seName);
}
