class ProductModel {
  String id;
  String name;
  String details;
  String image;
  String actualPrice;
  String offerPrice;
  String weight;
  String category;
  bool inStock;

  ProductModel({
    required this.id, required this.name, required this.details,
    required this.image, required this.actualPrice, required this.offerPrice,
    required this.weight, required this.category, this.inStock = true,
  });
}