class ProductModel {
  final String image;
  final String name;
  final double price;
  final String description;
  ProductModel({
    required this.image,
    required this.name,
    required this.price,
    required this.description
  });
  static List<ProductModel> Products=[
    ProductModel(
      image: "assets/product/Rectangle 344.png", 
      name: "Octo", 
      price: 100, 
      description: "reversible angora cardigan"
    ),
    ProductModel(
      image: "assets/product/Rectangle 344 (1).png", 
      name: "Octo", 
      price: 120, 
      description: "reversible angora cardigan"
    ),
    ProductModel(
      image: "assets/product/Rectangle 344 (2).png", 
      name: "Octo", 
      price: 70, 
      description: "reversible angora cardigan"
    ),
    ProductModel(
      image: "assets/product/Rectangle 344 (3).png", 
      name: "Octo", 
      price: 99, 
      description: "reversible angora cardigan"
    ),
    ProductModel(
      image: "assets/product/Rectangle 344 (4).png", 
      name: "Octo", 
      price: 86, 
      description: "reversible angora cardigan"
    ),
    ProductModel(
      image: "assets/product/Rectangle 344 (5).png", 
      name: "Octo", 
      price: 200, 
      description: "reversible angora cardigan"
    )
  ];
}
