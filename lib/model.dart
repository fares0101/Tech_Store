class CategoryModel {
  final String name;
  final String image;

  CategoryModel({required this.name ,required this.image});
}


class ProductModel {
  final String name;
  final String image;
  final String price;
  final String rate;
  final String rateCount;
  final String? description;
  final String? category;
  final List<String>? features;
  final Map<String, String>? specifications;
  final List<String>? colors;
  final bool? inStock;

  ProductModel({
    required this.name,
    required this.image,
    required this.price,
    required this.rate,
    required this.rateCount,
    this.description,
    this.category,
    this.features,
    this.specifications,
    this.colors,
    this.inStock = true,
  });
}