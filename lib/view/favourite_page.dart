import 'package:coffee_ui_app/controller/product_controller.dart';
import 'package:flutter/material.dart';

class FavouritePage extends StatefulWidget {
  const new({super.key});

  @override
  State<FavouritePage> createState() => _FavouritePageState();
}

class _FavouritePageState extends State<FavouritePage> {
  ProductController controller = ProductController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.grey[100],
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back, size: 30),
        ),
        title: Text("My favourite", style: TextStyle(fontSize: 20)),
        centerTitle: true,
      ),
      body: (ProductController.productFavourite.isEmpty)
          ? Center(
              child: Text(
                "Not Available product!",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
              ),
            )
          : Container(
              width: double.infinity,
              height: double.infinity,
              color: Colors.white,
              child: ListView.builder(
                itemCount: ProductController.productFavourite.length,
                itemBuilder: (context, index) {
                  final favourite = ProductController.productFavourite[index];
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
                              "${favourite.img}",
                              width: 100,
                              height: double.infinity,
                              fit: BoxFit.cover,
                            ),
                          ),
                          SizedBox(width: 20),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "${favourite.name}",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text("${favourite.description}"),
                              Text(
                                "\$${favourite.price}",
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
                                  icon: Icon(Icons.delete_outline, size: 20),
                                ),

                                Container(
                                  width: 100,
                                  height: 24,
                                  decoration: BoxDecoration(
                                    color: Colors.blueGrey[100],
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      IconButton(
                                        onPressed: () {
                                          setState(() {
                                            controller.decrementQty(index);
                                          });
                                        },
                                        icon: Icon(Icons.remove, size: 18),
                                      ),
                                      Text("${favourite.qty}"),
                                      IconButton(
                                        onPressed: () {
                                          setState(() {
                                            controller.incrementQty(index);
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
    );
  }
}
