import '../../../../core/error/failures.dart';
import '../models/product_model.dart';
import 'product_data_source.dart';

/// Sample catalogue used while there is no backend.
class ProductMockDataSource implements ProductDataSource {
  const ProductMockDataSource({this.delay = const Duration(milliseconds: 400)});

  final Duration delay;

  static const _products = [
    ProductModel(
      id: '1',
      name: 'A4 Notebook',
      description: '200 ruled pages with a hard cover.',
      category: 'Notebooks',
      price: 180,
      stock: 40,
    ),
    ProductModel(
      id: '2',
      name: 'Gel Pen Set',
      description: 'Ten smooth-writing pens in assorted colours.',
      category: 'Pens',
      price: 120,
      stock: 75,
    ),
    ProductModel(
      id: '3',
      name: 'Geometry Box',
      description: 'Compass, divider, protractor, set squares and ruler.',
      category: 'School Supplies',
      price: 250,
      stock: 18,
    ),
    ProductModel(
      id: '4',
      name: 'Sticky Notes',
      description: 'Four pads of 100 sheets each.',
      category: 'Office Supplies',
      price: 90,
      stock: 0,
    ),
  ];

  @override
  Future<List<ProductModel>> fetchProducts() async {
    await Future<void>.delayed(delay);
    return _products;
  }

  @override
  Future<ProductModel> fetchProduct(String id) async {
    await Future<void>.delayed(delay);
    return _products.firstWhere(
      (product) => product.id == id,
      orElse: () => throw const NotFoundFailure('Product not found.'),
    );
  }
}
