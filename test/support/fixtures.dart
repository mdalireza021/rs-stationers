Map<String, dynamic> productJson({int id = 1, String name = 'A5 Notebook'}) => {
  'Id': id,
  'Name': name,
  'SeName': 'a5-notebook',
  'DefaultPictureModel': null,
  'Price': 108,
  'FormattedPrice': 'tk 108.00',
  'OldPrice': 120,
  'FormattedOldPrice': 'tk 120.00',
  'Discount': 10,
  'InStock': true,
  'MarkAsNew': true,
};

Map<String, dynamic> categoryJson({
  int id = 2,
  String name = 'Stationery',
  List<Map<String, dynamic>> children = const [],
}) => {
  'Id': id,
  'Name': name,
  'SeName': name.toLowerCase(),
  'PictureUrl': null,
  'ShowOnHomepage': true,
  'SubCategories': children,
};

Map<String, dynamic> offerJson({
  num price = 1450,
  bool complete = true,
  int stock = 7,
}) => {
  'Sku': 'SNK',
  'Price': price,
  'FormattedPrice': 'tk $price',
  'InStock': stock > 0,
  'StockQuantity': stock,
  'StockAvailability': '$stock in stock',
  'IsSelectionComplete': complete,
  'MissingAttributeIds': complete ? <int>[] : <int>[1],
};

Map<String, dynamic> detailsJson({int id = 1001}) => {
  ...offerJson(),
  'Id': id,
  'ProductId': id,
  'Name': 'Canvas Sneaker',
  'FullDescription': '<p>Breathable.</p>',
  'Attributes': [
    {
      'Id': 1,
      'Name': 'Size',
      'ControlType': 'RadioList',
      'IsRequired': true,
      'Values': [
        {'Id': 11, 'Name': 'M', 'IsPreSelected': true},
        {'Id': 13, 'Name': 'XL', 'IsPreSelected': false},
      ],
    },
  ],
  'OrderMinimumQuantity': 1,
  'OrderMaximumQuantity': 10,
};

Map<String, dynamic> lineJson({String id = 'a1', int quantity = 2}) => {
  'Id': id,
  'ProductId': 1001,
  'ProductName': 'Canvas Sneaker',
  'AttributeInfo': 'Size: M',
  'Attributes': [
    {
      'AttributeId': 1,
      'ValueIds': [11],
    },
  ],
  'FormattedUnitPrice': 'tk 1,450.00',
  'FormattedSubTotal': 'tk 2,900.00',
  'Quantity': quantity,
  'OrderMinimumQuantity': 1,
  'OrderMaximumQuantity': 10,
  'Warnings': <String>[],
};

Map<String, dynamic> cartJson({
  List<Map<String, dynamic>> items = const [],
  bool? allowed,
  // The newer totals, which an older server leaves out.
  Map<String, dynamic> totals = const {},
}) => {
  'Items': items,
  'FormattedSubTotal': items.isEmpty ? 'tk 0.00' : 'tk 2,900.00',
  'AppliedCoupons': <Object>[],
  'TotalShoppingCartProducts': items.fold<int>(
    0,
    (sum, item) => sum + (item['Quantity'] as int),
  ),
  'Warnings': <String>[],
  'IsCheckoutAllowed': allowed ?? items.isNotEmpty,
  ...totals,
};

Map<String, dynamic> addressJson({int id = 1, bool isDefault = false}) => {
  'Id': id,
  'IsDefaultAddress': isDefault,
  'AddressType': 1,
  'FullName': 'Jane Doe',
  'Phone': '+8801700000000',
  'CountryId': 19,
  'DistrictId': 14,
  'DistrictName': 'Dhaka',
  'AreaId': 6,
  'AreaName': 'Mirpur',
  'StreetAddress': 'House 12, Road 5',
};

/// A dropdown as the server sends it.
List<Map<String, dynamic>> optionsJson(Map<int, String> entries) => [
  {'Value': '0', 'Text': 'Select'},
  for (final entry in entries.entries)
    {'Value': '${entry.key}', 'Text': entry.value},
];

/// The blank address form.
Map<String, dynamic> addressFormJson({bool emailEnabled = true}) => {
  'Id': 0,
  'AddressType': 1,
  'CountryId': 19,
  'AvailableDistricts': optionsJson({14: 'Dhaka'}),
  'EmailEnabled': emailEnabled,
  'EmailRequired': false,
  'PhoneEnabled': true,
  'PhoneRequired': true,
  'StreetAddressRequired': true,
  'ZipPostalCodeEnabled': true,
  'ZipPostalCodeRequired': false,
};

Map<String, dynamic> orderJson({
  num total = 2960,
  bool placed = false,
  String quote = 'quote-1',
}) => {
  if (!placed) 'ShippingQuote': quote,
  'OrderTotal': total,
  'FormattedOrderTotal': 'tk $total',
  'FormattedSubTotal': 'tk 2,900.00',
  'FormattedShipping': 'tk 60.00',
  'Items': [
    {'ProductId': 1001, 'ProductName': 'Canvas Sneaker', 'Quantity': 2},
  ],
  if (placed) ...{
    'OrderId': 1,
    'CustomOrderNumber': 'RS-000001',
    'CreatedOn': '2026-01-01T00:00:00.000Z',
    'OrderStatus': 'Pending',
    'PaymentStatus': 'Pending',
    'ShippingStatus': 'NotYetShipped',
    'IsCancellable': true,
  },
};
