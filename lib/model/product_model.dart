class ProductModel {
  String? img;
  String? name;
  String? size;
  String? description;
  double? price;
  int qty;
  bool? isFavourite;

  ProductModel({
    this.img,
    this.name,
    this.description,
    this.size,
    this.price,
    this.qty = 1,
    this.isFavourite = false
  });

  static final List<ProductModel> productList = [
    ProductModel(
      img: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTuvG04CnhgPeXwtDOWkEi1WUk9IxtZ2ygumgm31re7D02lVoG7GfQ6wg0&s=10",
      name: "Ice Cappuccino",
      description: "Delicious coffee",
      size: "M",
      price: 3.50,
    ),

    ProductModel(
      img: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcToQEwvNdcfdVzLhug0WAbqQRrMUdXVf4xAtoEwSCyCVlXodbeoA9f9_MF-&s=10",
      name: "Manila",
      size: "S",
      price: 2.50,
      description: "Delicious coffee",
    ),

    ProductModel(
      img: "https://static1.squarespace.com/static/568e8fe6b204d5cbecd5c77e/56915062d82d5eff6cba017c/643475a6320ca72994129166/1743720385852/Strawberry+Matcha+Iced+Latte-7991.jpg?format=1500w",
      name: "Matcha Latte",
      size: "L",
      price: 4.50,
      description: "Delicious coffee",
    ),

    ProductModel(
      img: "https://www.thecookierookie.com/wp-content/uploads/2021/05/featured-iced-espresso-recipe.jpg",
      name: "Ice Espresso",
      size: "M",
      price: 3.50,
      description: "Delicious coffee",
    ),

    ProductModel(
      img: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTg8W_r2oSSldhixnbdLcwN3rrTdmVnW1nblwrDqBn6Th-vwO68DdHRBKk&s=10",
      name: "Ice Americano",
      size: "L",
      price: 3.50,
      description: "Delicious coffee",
    ),

    ProductModel(
      img: "https://roastingparty.com/cdn/shop/articles/ICE_LATTE_4e9b2b1a-bcce-4ce0-ae99-a4c405e3cca1_1728x.jpg?v=1749806866",
      name: "Ice Latte",
      size: "S",
      price: 3.50,
      description: "Delicious coffee",
    ),
  ];
}
