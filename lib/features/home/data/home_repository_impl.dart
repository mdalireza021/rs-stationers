import '../../../core/network/api_client.dart';
import '../../../core/network/endpoints.dart';
import '../../catalog/domain/entities/listing.dart';
import '../../catalog/domain/entities/product_summary.dart';
import '../domain/entities/app_settings.dart';
import '../domain/entities/home_slider.dart';
import '../domain/repositories/home_repository.dart';

class HomeRepositoryImpl implements HomeRepository {
  const HomeRepositoryImpl(this._api);

  final ApiClient _api;

  @override
  Future<AppSettings> getSettings() async {
    // Without the token: an expired one must not skip the store-closed and
    // update checks.
    final response = await _api.get(
      Endpoints.appLandingSettings,
      anonymous: true,
    );
    return AppSettings.fromJson(response.object);
  }

  @override
  Future<HomeSlider> getSlider() async {
    final response = await _api.get(Endpoints.sliders);
    return HomeSlider.fromJson(response.object);
  }

  @override
  Future<List<ProductSummary>> getFeaturedProducts() async {
    final response = await _api.get(Endpoints.featuredProducts);
    return ProductPage.fromJson(response.object).items;
  }
}
