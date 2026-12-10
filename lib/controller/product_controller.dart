import 'package:coffee_ui_app/model/product_model.dart';

class ProductController extends ProductModel {
  static final List<ProductModel> productCart = [];
  static final List<ProductModel> productFavourite = [];


  double deliveryFee = 3;

  void addToProduct(ProductModel pro) {
    productCart.add(pro);
  }

  void incrementQty(int index) {
    productCart[index].qty++;
  }

  void decrementQty(int index) {
    productCart[index].qty--;
    if (productCart[index].qty == 0) {
      removeProduct(index);
    }
  }

  void removeProduct(int index) {
    productCart.removeAt(index);
  }

  double subTotal() {
    double subtotal = 0;
    for (int i = 0; i < productCart.length; i++) {
      subtotal += (productCart[i].price! * productCart[i].qty);
    }
    return subtotal;
  }

  double totalPrice() {
    return subTotal() + deliveryFee;
  }

  void addToFavourite(ProductModel pro) {
    productFavourite.add(pro);
  }

  void removeFavourite(int index) {
    productFavourite.removeAt(index);
  }

  
}
