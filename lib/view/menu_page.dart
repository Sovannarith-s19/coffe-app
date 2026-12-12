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
  final TextEditingController searchController = TextEditingController();
  // Original product list
  final List<ProductModel> allProducts = ProductModel.productList;
  List<ProductModel> filterProducts = [];
  String searchQuery = "";

  void filterProduct(String query) {
    searchQuery = query.trim().toLowerCase();

    final results = allProducts.where((product) {
      final productName = product.name?.toLowerCase() ?? "";

      return productName.contains(searchQuery);
    }).toList();

    setState(() {
      filterProducts = results;
    });
  }

  @override
  void initState() {
    super.initState();
    filterProducts = ProductModel.productList;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        
        centerTitle: false,
        title: Text("Our Menu",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
        backgroundColor: Colors.grey[100]),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(8.0,0,8.0,10),
            child: TextField(
              
              controller: searchController,
              onChanged: filterProduct,
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.blueGrey[50],
                labelText: "Search drinks",
                prefixIcon: Icon(Icons.search, size: 25),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(8.0, 0, 8.0, 0),
            child: Container(
              width: double.infinity,
              height: 40,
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

          Expanded(
            child: Container(
              width: double.infinity,
              height: 900,
              child: ListView.builder(
                scrollDirection: Axis.vertical,
                itemCount: filterProducts.length,
                itemBuilder: (context, index) {
                  final productMenu = filterProducts[index];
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
                        height: 120,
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
                                height: double.infinity,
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
          ),
        ],
      ),
    );
  }
}
