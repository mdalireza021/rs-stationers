Map<String, dynamic> productJson({int id = 1, String name = 'A5 Notebook'}) => {
  'ProductId': id,
  'Name': name,
  'Slug': 'a5-notebook',
  'ImageUrl': null,
  'Price': '108.00',
  'RegularPrice': '120.00',
  'OnSale': true,
  'Currency': 'tk',
  'Availability': 'IN_STOCK',
  'MaxPrice': '108.00',
  'HasOptions': false,
  'DefaultVariantId': 5001,
  'MarkAsNew': true,
};

/// A page of the product list.
Map<String, dynamic> pageJson(
  List<Map<String, dynamic>> items, {
  int page = 1,
  int totalPages = 1,
  int? total,
}) => {
  'Items': items,
  'PageNumber': page,
  'PageSize': 20,
  'TotalCount': total ?? items.length,
  'TotalPages': totalPages,
};

Map<String, dynamic> categoryJson({
  int id = 2,
  String name = 'Stationery',
  List<Map<String, dynamic>> children = const [],
}) => {
  'CategoryId': id,
  'Name': name,
  'Slug': name.toLowerCase(),
  'ImageUrl': null,
  'ShowOnHomepage': true,
  'Children': children,
};

Map<String, dynamic> variantJson(
  int id,
  List<int> options, {
  String price = '1450.00',
  String availability = 'IN_STOCK',
  int max = 10,
}) => {
  'VariantId': id,
  'Sku': 'SNK-$id',
  'OptionIds': options,
  'Price': price,
  'RegularPrice': price,
  'OnSale': false,
  'Currency': 'tk',
  'Availability': availability,
  'Images': <Object>[],
  'MinQuantity': 1,
  'MaxQuantity': max,
};

/// A shoe in two sizes and two colours; there is no black XL.
Map<String, dynamic> detailsJson({int id = 1001}) => {
  'ProductId': id,
  'Name': 'Canvas Sneaker',
  'Slug': 'canvas-sneaker',
  'Description': '<p>Breathable.</p>',
  'Options': [
    {
      'AttributeId': 1,
      'Name': 'Size',
      'Values': [
        {'OptionId': 11, 'Value': 'M'},
        {'OptionId': 13, 'Value': 'XL'},
      ],
    },
    {
      'AttributeId': 2,
      'Name': 'Colour',
      'Values': [
        {'OptionId': 21, 'Value': 'Black'},
        {'OptionId': 22, 'Value': 'White'},
      ],
    },
  ],
  'Variants': [
    variantJson(5001, [11, 21]),
    variantJson(5002, [13, 22], price: '1550.00', max: 3),
    variantJson(5003, [11, 22], availability: 'OUT_OF_STOCK'),
  ],
  'SelectedVariantId': 5001,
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
