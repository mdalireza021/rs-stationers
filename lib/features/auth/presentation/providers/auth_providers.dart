import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../auth_injection.dart';
import '../../domain/entities/customer_form.dart';

part 'auth_providers.g.dart';

@riverpod
Future<CustomerForm> registerForm(Ref ref) =>
    ref.watch(authRepositoryProvider).getRegisterForm();
