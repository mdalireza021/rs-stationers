import '../../../core/network/api_client.dart';
import '../../catalog/domain/entities/product_summary.dart';
import '../domain/entities/app_settings.dart';
import '../domain/entities/home_slider.dart';
import '../domain/repositories/home_repository.dart';

class HomeRepositoryImpl implements HomeRepository {
  const HomeRepositoryImpl(this._api);

  final ApiClient _api;

  @override
  Future<AppSettings> getSettings() async {
    final response = await _api.get('/home/applandingsettings');
    return AppSettings.fromJson(response.object);
  }

  @override
  Future<HomeSlider> getSlider() async {
    final response = await _api.get('/home/sliders');
    return HomeSlider.fromJson(response.object);
  }

  @override
  Future<List<ProductSummary>> getFeaturedProducts() async {
    final response = await _api.get('/home/featuredproducts');
    return response.list.map(ProductSummary.fromJson).toList();
  }
}
