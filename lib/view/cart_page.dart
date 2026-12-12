import 'package:coffee_ui_app/controller/product_controller.dart';
import 'package:flutter/material.dart';

class CartPage extends StatefulWidget {
  const new({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  ProductController controller = ProductController();
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Scaffold(
        backgroundColor: Colors.grey[100],
        appBar: AppBar(
          backgroundColor: Colors.grey[100],
          title: Text(
            "Your Cart",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          actions: [
            IconButton(
              onPressed: () {},
              icon: Icon(Icons.delete_outline, size: 30),
            ),
          ],
        ),
        body: (ProductController.productCart.isEmpty)
            ? Center(
                child: Text("Product is empty", style: TextStyle(fontSize: 20)),
              )
            : Column(
              children: [
                Padding(
                    padding: const EdgeInsets.fromLTRB(8.0, 10, 8.0, 0),
                    child: Column(
                      
                      children: [
                        Container(
                          width: double.infinity,
                          height: 400,
                          
                          child: ListView.builder(
                            scrollDirection: Axis.vertical,
                            itemCount: ProductController.productCart.length,
                            itemBuilder: (context, index) {
                              final proCart = ProductController.productCart[index];
                              return Card(
                                child: Container(
                                  width: double.infinity,
                                  height: 100,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(12),
                                    color: Colors.white,
                                  ),
                                  child: Row(
                                    children: [
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(12),
                                        child: Image.network(
                                          "${proCart.img}",
                                          width: 80,
                                          height: double.infinity,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                      SizedBox(width: 10),
                                      Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceEvenly,
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            "${proCart.name}",
                                            style: TextStyle(
                                              fontSize: 18,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          Text("${proCart.description}"),
                                          Text(
                                            "\$${proCart.price}",
                                            style: TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                      Spacer(),
                                      Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Column(
                                          mainAxisAlignment: MainAxisAlignment.center,
                
                                          children: [
                                            IconButton(
                                              onPressed: () {
                                                setState(() {
                                                  controller.removeProduct(index);
                                                });
                                              },
                                              icon: Icon(
                                                Icons.delete_outline,
                                                size: 20,
                                              ),
                                            ),
                
                                            Container(
                                              width: 120,
                                              height: 24,
                                              decoration: BoxDecoration(
                                                color: Colors.blueGrey[100],
                                                borderRadius: BorderRadius.circular(
                                                  20,
                                                ),
                                              ),
                                              child: Row(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.center,
                                                mainAxisAlignment:
                                                    MainAxisAlignment.spaceEvenly,
                                                children: [
                                                  IconButton(
                                                    onPressed: () {
                                                      setState(() {
                                                        controller.decrementQty(
                                                          index,
                                                        );
                                                      });
                                                    },
                                                    icon: Icon(
                                                      Icons.remove,
                                                      size: 18,
                                                    ),
                                                  ),
                                                  Text("${proCart.qty}"),
                                                  IconButton(
                                                    onPressed: () {
                                                      setState(() {
                                                        controller.incrementQty(
                                                          index,
                                                        );
                                                      });
                                                    },
                                                    icon: Icon(Icons.add, size: 18),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                        
                      ],
                    ),
                  ),
                  Spacer(),
                        Container(
                          width: double.infinity,
                          height: 210,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(12),
                              topRight: Radius.circular(12),
                            ),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(20.0, 20.0, 20, 0),
                            child: Column(
                             // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Text(
                                      "SubTotal",
                                      style: TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    Spacer(),
                                    Text(
                                      "\$${controller.subTotal()}",
                                      style: TextStyle(fontSize: 20),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 8.0),
                                Row(
                                  children: [
                                    Text(
                                      "Delivery Fee",
                                      style: TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    Spacer(),
                                    Text(
                                      "\$${controller.deliveryFee}",
                                      style: TextStyle(fontSize: 20),
                                    ),
                                  ],
                                ),
                                Divider(),
                                SizedBox(height: 8.0),
                                Row(
                                  children: [
                                    Text(
                                      "Total",
                                      style: TextStyle(
                                        fontSize: 25,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    Spacer(),
                                    Text(
                                      "\$${controller.totalPrice()}",
                                      style: TextStyle(
                                        fontSize: 25,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                                // SizedBox(height: 20),
                                Spacer(),
                                ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    fixedSize: Size(500, 50),
                                    backgroundColor: Colors.green[900],
                                  ),
                                  onPressed: () {
                                    Navigator.pushNamed(context, '/payment');
                                  },
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        "Payment Checklist",
                                        style: TextStyle(
                                          fontSize: 20,
                                          fontWeight: FontWeight.w500,
                                          color: Colors.white,
                                        ),
                                      ),
                                      SizedBox(width: 10),
                                      Icon(
                                        Icons.arrow_right_alt,
                                        size: 20,
                                        color: Colors.white,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
              ],
            ),
      ),
    );
  }
}
