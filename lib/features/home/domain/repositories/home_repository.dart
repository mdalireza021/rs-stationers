import '../../../catalog/domain/entities/product_summary.dart';
import '../entities/app_settings.dart';
import '../entities/home_slider.dart';

/// Methods throw a `Failure` when they cannot complete.
abstract interface class HomeRepository {
  Future<AppSettings> getSettings();

  Future<HomeSlider> getSlider();

  Future<List<ProductSummary>> getFeaturedProducts();
}
