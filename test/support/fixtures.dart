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
