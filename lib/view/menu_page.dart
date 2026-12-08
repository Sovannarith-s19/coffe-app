import 'package:coffee_ui_app/model/product_model.dart';
import 'package:coffee_ui_app/view/detail_page.dart';
import 'package:flutter/material.dart';

class MenuPage extends StatefulWidget {
  const new({super.key});

  @override
  State<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
  String selectedMenu = "all";
  String favourite = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 227, 227, 227),
      appBar: AppBar(
        // leading: IconButton(
        //   onPressed: () {
        //     Navigator.pop(context);
        //   },
        //   icon: Icon(Icons.arrow_back, size: 30),
        // ),
        
        backgroundColor: const Color.fromARGB(255, 227, 227, 227),
        title: Text(
          "Our Menu",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
        ),
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.search, size: 30)),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: IconButton(onPressed: (){}, icon: Icon(Icons.card_travel_outlined,size: 30,)),
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(8.0, 0, 8.0, 0),
              child: Container(
                width: double.infinity,
                height: 45,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: selectedMenu == "all"
                            ? Colors.green[900]
                            : Colors.grey[200],
                      ),
                      onPressed: () {
                        setState(() {
                          selectedMenu = "all";
                        });
                      },
                      child: Text(
                        "All",
                        style: TextStyle(
                          color: selectedMenu == "all"
                              ? Colors.white
                              : Colors.black,
                          fontSize: 16,
                        ),
                      ),
                    ),
                    SizedBox(width: 10),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: selectedMenu == "hot"
                            ? Colors.green[900]
                            : Colors.grey[200],
                      ),
                      onPressed: () {
                        setState(() {
                          selectedMenu = "hot";
                        });
                      },
                      child: Text(
                        "Hot Coffee",
                        style: TextStyle(
                          color: selectedMenu == "hot"
                              ? Colors.white
                              : Colors.black,
                          fontSize: 16,
                        ),
                      ),
                    ),
                    SizedBox(width: 10),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: selectedMenu == "ice"
                            ? Colors.green[900]
                            : Colors.grey[200],
                      ),
                      onPressed: () {
                        setState(() {
                          selectedMenu = "ice";
                        });
                      },
                      child: Text(
                        "Ice Coffee",
                        style: TextStyle(
                          color: selectedMenu == "ice"
                              ? Colors.white
                              : Colors.black,
                          fontSize: 16,
                        ),
                      ),
                    ),
                    SizedBox(width: 10),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: selectedMenu == "matcha"
                            ? Colors.green[900]
                            : Colors.grey[200],
                      ),
                      onPressed: () {
                        setState(() {
                          selectedMenu = "matcha";
                        });
                      },
                      child: Text(
                        "Matcha",
                        style: TextStyle(
                          color: selectedMenu == "matcha"
                              ? Colors.white
                              : Colors.black,
                          fontSize: 16,
                        ),
                      ),
                    ),
                    SizedBox(width: 10),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: selectedMenu == "popular"
                            ? Colors.green[900]
                            : Colors.grey[200],
                      ),
                      onPressed: () {
                        setState(() {
                          selectedMenu = "popular";
                        });
                      },
                      child: Text(
                        "Popular",
                        style: TextStyle(
                          color: selectedMenu == "popular"
                              ? Colors.white
                              : Colors.black,
                          fontSize: 16,
                        ),
                      ),
                    ),
                    SizedBox(width: 10),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: selectedMenu == "recommended"
                            ? Colors.green[900]
                            : Colors.grey[200],
                      ),
                      onPressed: () {
                        setState(() {
                          selectedMenu = "recommended";
                        });
                      },
                      child: Text(
                        "Recommended",
                        style: TextStyle(
                          color: selectedMenu == "recommended"
                              ? Colors.white
                              : Colors.black,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 12),

            Container(
              width: double.infinity,
              height: 900,
              child: ListView.builder(
                scrollDirection: Axis.vertical,
                itemCount: ProductModel.productList.length,
                itemBuilder: (context, index) {
                  final productMenu = ProductModel.productList[index];
                  return InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DetailPage(pro: productMenu),
                        ),
                      );
                    },
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(12.0, 4.0, 12.0, 0),
                      child: Container(
                        width: double.infinity,
                        height: 100,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),

                        child: Row(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Image.network(
                                "${productMenu.img}",
                                width: 150,
                                fit: BoxFit.cover,
                              ),
                            ),
                            SizedBox(width: 16),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "${productMenu.name}",
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                Text(
                                  "${productMenu.description}",
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                SizedBox(height: 12),
                                Text(
                                  "\$${productMenu.price}",
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                            Spacer(),
                            IconButton(
                              onPressed: () {},
                              icon: Icon(Icons.add_circle, size: 25),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            
          ],
        ),
      ),
    );
  }
}
