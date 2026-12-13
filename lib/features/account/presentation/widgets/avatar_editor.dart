import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/error/failure_mapper.dart';
import '../../../../core/l10n/l10n.dart';
import '../../../../core/theme/app_tokens.dart';
import '../../../../core/utils/avatar_image.dart';
import '../../../../core/widgets/feedback.dart';
import '../../../home/presentation/providers/home_providers.dart';
import '../../account_injection.dart';
import '../providers/account_providers.dart';

/// The customer's picture, or the first letter of [name] without one.
class UserAvatar extends StatelessWidget {
  const UserAvatar({super.key, required this.name, this.url, this.radius = 20});

  final String name;
  final String? url;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final initial = name.trim().isEmpty ? '?' : name.trim()[0].toUpperCase();
    final fallback = Text(initial, style: TextStyle(fontSize: radius * 0.9));
    final url = this.url;
    return CircleAvatar(
      radius: radius,
      child: url == null
          ? fallback
          : ClipOval(
              child: CachedNetworkImage(
                imageUrl: url,
                width: radius * 2,
                height: radius * 2,
                fit: BoxFit.cover,
                errorWidget: (_, _, _) => Center(child: fallback),
              ),
            ),
    );
  }
}

/// Shows the avatar with controls to change or remove it. Upload controls
/// need the store to allow it; removing is always possible.
class AvatarEditor extends ConsumerStatefulWidget {
  const AvatarEditor({super.key, required this.name, required this.url});

  final String name;
  final String? url;

  @override
  ConsumerState<AvatarEditor> createState() => _AvatarEditorState();
}

class _AvatarEditorState extends ConsumerState<AvatarEditor> {
  var _busy = false;

  Future<void> _run(Future<void> Function() action) async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      await action();
      ref.invalidate(profileProvider);
    } catch (error) {
      if (mounted) showMessage(context, mapToFailure(error).message);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _upload() async {
    final maxBytes =
        ref.read(appSettingsProvider).value?.avatarMaximumSizeBytes ?? 20000;
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (picked == null) return;
    await _run(() async {
      final image = await shrinkAvatar(await picked.readAsBytes(), maxBytes);
      if (image == null) {
        if (mounted) {
          showMessage(context, context.tr(StringKeys.accountAvatarInvalid));
        }
        return;
      }
      await ref
          .read(accountRepositoryProvider)
          .uploadAvatar(
            image.bytes,
            filename: AvatarImage.filename,
            contentType: AvatarImage.contentType,
          );
    });
  }

  Future<void> _remove() =>
      _run(() => ref.read(accountRepositoryProvider).deleteAvatar());

  @override
  Widget build(BuildContext context) {
    final allowed =
        ref.watch(appSettingsProvider).value?.allowCustomersToUploadAvatars ==
        true;
    final hasAvatar = widget.url != null;
    return Column(
      spacing: Space.sm,
      children: [
        UserAvatar(name: widget.name, url: widget.url, radius: 44),
        if (_busy)
          const SizedBox.square(
            dimension: 24,
            child: CircularProgressIndicator(strokeWidth: 2),
          )
        else
          Wrap(
            alignment: WrapAlignment.center,
            spacing: Space.sm,
            children: [
              if (allowed)
                TextButton.icon(
                  onPressed: _upload,
                  icon: const Icon(Icons.photo_camera_outlined),
                  label: Text(
                    context.tr(
                      hasAvatar
                          ? StringKeys.accountAvatarChange
                          : StringKeys.accountAvatarAdd,
                    ),
                  ),
                ),
              if (hasAvatar)
                TextButton.icon(
                  onPressed: _remove,
                  icon: const Icon(Icons.delete_outline),
                  label: Text(context.tr(StringKeys.accountAvatarRemove)),
                ),
            ],
          ),
      ],
    );
  }
}
