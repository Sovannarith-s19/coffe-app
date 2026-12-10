import 'package:coffee_ui_app/controller/product_controller.dart';
import 'package:coffee_ui_app/model/product_model.dart';
import 'package:coffee_ui_app/view/detail_page.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const new({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController search = TextEditingController();
  ProductController controller = ProductController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 244, 240, 240),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12.0, 0, 12.0, 0),
          child: Column(
            children: [
              Row(
                children: [
                  Column(
                    children: [
                      Container(
                        width: 200,
                        height: 60,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Good Morning"),
                            Text(
                              "Moun Sovannarith",
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Spacer(),
                  IconButton(
                    onPressed: () {
                      Navigator.pushNamed(context, "/favourite");
                    },
                    icon: Icon(Icons.favorite_outline, size: 30),
                  ),
                  InkWell(
                    onTap: () => Navigator.pushNamed(context, "/profile"),
                    child: CircleAvatar(
                      radius: 20,
                      backgroundImage: AssetImage("assets/images/profile.jpg"),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12),
              TextField(
                controller: search,
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.search),
                  hintText: "Search your favourite coffee",
                  suffixIcon: Icon(Icons.coffee),
                  filled: true,
                  fillColor: Colors.blueGrey[50],
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),
              ),
              SizedBox(height: 12),
              Stack(
                children: [
                  Container(
                    width: double.infinity,
                    height: 240,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: Colors.blueGrey,
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.asset(
                        "assets/images/banner_coffee.jpg",
                        fit: BoxFit.fill,
                      ),
                    ),
                  ),
                  Positioned(
                    left: 20,
                    top: 80,
                    child: Column(
                      children: [
                        Text(
                          "Get 20% Off",
                          style: TextStyle(
                            fontSize: 24,
                            color: Colors.white,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Text(
                          "Find your first order",
                          style: TextStyle(color: Colors.white),
                        ),
                        SizedBox(height: 24),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            fixedSize: Size(200, 46),
                            backgroundColor: const Color.fromARGB(
                              255,
                              17,
                              80,
                              19,
                            ),
                          ),

                          onPressed: () {},
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,

                            children: [
                              Text(
                                "Order Now",
                                style: TextStyle(
                                  fontSize: 18,
                                  color: Colors.white,
                                ),
                              ),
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
                ],
              ),
              SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    children: [
                      InkWell(
                        onTap: () {},
                        child: Container(
                          width: 80,
                          height: 80,
                          decoration: BoxDecoration(
                            color: const Color.fromARGB(255, 223, 213, 213),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Icon(Icons.coffee, size: 40),
                        ),
                      ),
                      SizedBox(height: 12),
                      Text("Coffee", style: TextStyle(fontSize: 18)),
                    ],
                  ),
                  Column(
                    children: [
                      InkWell(
                        onTap: () {},
                        child: Container(
                          width: 80,
                          height: 80,
                          decoration: BoxDecoration(
                            color: const Color.fromARGB(255, 223, 213, 213),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Icon(Icons.local_drink, size: 40),
                        ),
                      ),
                      SizedBox(height: 12),
                      Text("Coffee", style: TextStyle(fontSize: 18)),
                    ],
                  ),
                  Column(
                    children: [
                      InkWell(
                        onTap: () {},
                        child: Container(
                          width: 80,
                          height: 80,
                          decoration: BoxDecoration(
                            color: const Color.fromARGB(255, 223, 213, 213),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Icon(Icons.local_drink, size: 40),
                        ),
                      ),
                      SizedBox(height: 12),
                      Text("Coffee", style: TextStyle(fontSize: 18)),
                    ],
                  ),
                  Column(
                    children: [
                      InkWell(
                        onTap: () {},
                        child: Container(
                          width: 80,
                          height: 80,
                          decoration: BoxDecoration(
                            color: const Color.fromARGB(255, 223, 213, 213),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Icon(Icons.coffee, size: 40),
                        ),
                      ),
                      SizedBox(height: 12),
                      Text("Coffee", style: TextStyle(fontSize: 18)),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Popurlar Drinks",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.pushNamed(context, '/menu');
                    },
                    child: Row(
                      children: [Text("See all"), Icon(Icons.arrow_right)],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12),

              GridView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  childAspectRatio: 2 / 2.8,
                ),
                itemCount: ProductModel.productList.length,
                itemBuilder: (context, index) {
                  final products = ProductModel.productList[index];
                  return InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DetailPage(pro: products),
                        ),
                      );
                    },
                    child: Stack(
                      children: [
                        Card(
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(20),
                                topRight: Radius.circular(20),
                                bottomLeft: Radius.circular(12),
                                bottomRight: Radius.circular(12),
                              ),
                              color: Colors.white,
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Center(
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(20),
                                      topRight: Radius.circular(20),
                                    ),
                                    child: Image.network(
                                      "${products.img}",
                                      width: double.infinity,
                                      height: 150,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Text(
                                    "${products.name}",
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Text(
                                    "\$${products.price}",
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: IconButton(
                            onPressed: () {
                              setState(() {
                                if (products.isFavourite == false) {
                                  products.isFavourite = true;
                                  controller.addToFavourite(products);
                                } else {
                                  products.isFavourite = false;
                                  controller.removeFavourite(index);
                                }
                              });
                            },
                            icon: (products.isFavourite == true)
                                ? Icon(
                                    Icons.favorite,
                                    size: 30,
                                    color: Colors.white,
                                  )
                                : Icon(
                                    Icons.favorite_outline,
                                    size: 30,
                                    color: Colors.white,
                                  ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
