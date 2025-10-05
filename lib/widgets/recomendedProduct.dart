class Product {
  final String name ;
  final String image;
  final String price ;

  Product({required this.name, required this.image, required this.price});

}

List <Product> products = [
  Product(name: "Honey lime combo", image: "assets/images/Honey_Lime.png", price: "800 TK"),
  Product(name: "Berry mango combo", image: "assets/images/Glowing_Berry.png", price: "800 TK")
];