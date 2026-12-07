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
