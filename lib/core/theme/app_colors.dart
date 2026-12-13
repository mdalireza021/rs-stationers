import 'package:material_ui/material_ui.dart';

/// Brand colours. Change [seed] to restyle the whole app.
abstract final class AppColors {
  static const seed = Color(0xFF1F4E8C);
  static const black = Color(0xff000000);
}

/// Meanings Material's scheme has no slot for.
@immutable
class StoreColors extends ThemeExtension<StoreColors> {
  const StoreColors({
    required this.offer,
    required this.onOffer,
    required this.success,
    required this.successContainer,
    required this.warning,
    required this.warningContainer,
  });

  static const light = StoreColors(
    offer: Color(0xFFFFC24B),
    onOffer: Color(0xFF3A2600),
    success: Color(0xFF1B6E3C),
    successContainer: Color(0xFFDDF3E4),
    warning: Color(0xFF8A5200),
    warningContainer: Color(0xFFFFEBCC),
  );

  static const dark = StoreColors(
    offer: Color(0xFFFFC24B),
    onOffer: Color(0xFF3A2600),
    success: Color(0xFF8BD8A6),
    successContainer: Color(0xFF123D24),
    warning: Color(0xFFFFC977),
    warningContainer: Color(0xFF4A3000),
  );

  final Color offer;
  final Color onOffer;
  final Color success;
  final Color successContainer;
  final Color warning;
  final Color warningContainer;

  @override
  StoreColors copyWith() => this;

  @override
  StoreColors lerp(StoreColors? other, double t) {
    if (other == null) return this;
    Color mix(Color a, Color b) => Color.lerp(a, b, t)!;
    return StoreColors(
      offer: mix(offer, other.offer),
      onOffer: mix(onOffer, other.onOffer),
      success: mix(success, other.success),
      successContainer: mix(successContainer, other.successContainer),
      warning: mix(warning, other.warning),
      warningContainer: mix(warningContainer, other.warningContainer),
    );
  }
}

extension StoreTheme on BuildContext {
  ColorScheme get colors => Theme.of(this).colorScheme;
  TextTheme get texts => Theme.of(this).textTheme;
  StoreColors get store => Theme.of(this).extension<StoreColors>()!;
}
