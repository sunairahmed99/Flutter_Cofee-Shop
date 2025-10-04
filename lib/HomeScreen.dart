import 'package:flutter/material.dart';
import 'package:flutter_application_6/DetailScreen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => HomeApp();
}

class HomeApp extends State<HomeScreen> {
  int currentindex = 0;

  List<String> category = [
    "All",
    "Espresso",
    "Americano",
    "Latte",
    "Cappuccino",
    "Macchiato",
    "Mocha",
    "Flat White",
    "Cold Brew",
    "Iced Coffee",
    "Frappuccino",
    "Affogato",
    "Ristretto",
    "Café au Lait",
    "Irish Coffee",
    "Turkish Coffee",
  ];

  List<Map<String, dynamic>> coffeeItems = [
    {
      "title": "Espresso Shot",
      "description": "A strong and bold coffee shot",
      "price": "\$3.50",
      "rating": "4.5",
      "image": "assets/images/Espresso.png"
    },
    {
      "title": "Iced Vanilla Latte",
      "description": "A strong and bold coffee shot",
      "price": "\$4.50",
      "rating": "3.5",
      "image": "assets/images/Latte.png"
    },
    {
      "title": "Cold Coffee",
      "description": "A strong and bold coffee shot",
      "price": "\$4.80",
      "rating": "4.5",
      "image": "assets/images/Cold Coffee.png"
    },
    {
      "title": "Black Coffee",
      "description": "A strong and bold coffee shot",
      "price": "\$5.50",
      "rating": "4.1",
      "image": "assets/images/Black Coffee.png"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Good Morning",
                style: TextStyle(fontSize: 14, color: Colors.white)),
            SizedBox(height: 5),
            Text("Dear User",
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white)),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.notifications, color: Colors.orange),
          )
        ],
      ),

      body: GestureDetector(
        onTap: () {
          FocusScope.of(context).unfocus(); // Dismiss the keyboard
        },
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.only(
                bottom: 20), // avoid content hiding behind bottom bar
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 🔍 Search Bar
                Container(
                  margin: EdgeInsets.only(top: 20, right: 15, left: 15),
                  decoration: BoxDecoration(
                      color: Colors.grey.shade900,
                      borderRadius: BorderRadius.circular(10)),
                  height: 50,
                  child: Row(
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 10),
                        child: Icon(Icons.search, color: Colors.white),
                      ),
                      Expanded(
                        child: TextFormField(
                          style: TextStyle(color: Colors.white),
                          decoration: InputDecoration(
                            hintText: "Search For Coffee",
                            hintStyle: TextStyle(color: Colors.white),
                            border: InputBorder.none,
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.only(right: 10),
                        child: Icon(Icons.add_box, color: Colors.white),
                      )
                    ],
                  ),
                ),

                // 🎉 Promo Banner
                Container(
                  padding: EdgeInsets.symmetric(vertical: 10),
                  margin: EdgeInsets.only(top: 10, right: 8, left: 8),
                  height: 290,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Colors.brown.shade400,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Padding(
                          padding: EdgeInsets.only(left: 20, top: 20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                margin: EdgeInsets.only(top: 30),
                                padding: EdgeInsets.symmetric(
                                    vertical: 3, horizontal: 12),
                                decoration: BoxDecoration(
                                    color: Colors.grey.shade400,
                                    borderRadius: BorderRadius.circular(10)),
                                child: Text(
                                  "PROMO",
                                  style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white),
                                ),
                              ),
                              SizedBox(height: 15),
                              Text(
                                "Get 20% off on your first order",
                                style: TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white),
                              )
                            ],
                          ),
                        ),
                      ),
                      Expanded(
                        child: Image.asset("assets/images/Latte.png"),
                      )
                    ],
                  ),
                ),

                // ☕ Category List
                Container(
                  margin: EdgeInsets.only(top: 18, left: 6, right: 10),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: category.asMap().entries.map((entry) {
                        int index = entry.key;
                        String val = entry.value;

                        bool checkindex = index == currentindex;

                        return Container(
                          margin: EdgeInsets.symmetric(horizontal: 13),
                          padding:
                              EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                          decoration: checkindex
                              ? BoxDecoration(
                                  color: Colors.orange,
                                  borderRadius: BorderRadius.circular(10))
                              : null,
                          child: GestureDetector(
                            onTap: () {
                              setState(() {
                                currentindex = index;
                              });
                            },
                            child: Text(
                              val,
                              style: TextStyle(
                                color:
                                    checkindex ? Colors.white : Colors.orange,
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ),

                // 📜 Coffee List
                ListView.builder(
                  itemCount: coffeeItems.length,
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  padding: EdgeInsets.only(top: 17),
                  itemBuilder: (context, index) {
                    final item = coffeeItems[index];
                    return GestureDetector(
                      onTap: () {
                        FocusScope.of(context).unfocus();
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DetailScreen(),
                          ),
                        );
                      },
                      child: Container(
                        height: 140,
                        width: double.infinity,
                        margin:
                            EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: Colors.grey.shade900,
                        ),
                        child: Row(
                          children: [
                            Container(
                              margin: EdgeInsets.all(9),
                              child: Image.asset(
                                item["image"],
                                height: 120,
                                width: 120,
                              ),
                            ),
                            Expanded(
                              child: Padding(
                                padding: EdgeInsets.only(top: 15),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(item["title"],
                                        style: TextStyle(
                                            color: Colors.white, fontSize: 21)),
                                    SizedBox(height: 6),
                                    Text(item["description"],
                                        style: TextStyle(
                                            color: Colors.grey, fontSize: 16)),
                                    SizedBox(height: 9),
                                    Row(
                                      children: [
                                        Text(item["price"],
                                            style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 21)),
                                        Spacer(),
                                        Icon(Icons.star, color: Colors.orange),
                                        SizedBox(width: 3),
                                        Text(item["rating"],
                                            style:
                                                TextStyle(color: Colors.white)),
                                        SizedBox(width: 10),
                                      ],
                                    )
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),

      // 🔻 Bottom Navigation Bar
      bottomNavigationBar: BottomAppBar(
        padding: EdgeInsets.only(bottom: 3),
        height: 50,
        color: Colors.black38,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            IconButton(
              onPressed: () {
                FocusScope.of(context)
                    .unfocus(); // 👈 Remove focus and dismiss keyboard
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => DetailScreen()),
                );
              },
              icon: Icon(Icons.home, color: Colors.white, size: 30),
            ),
            IconButton(
              onPressed: () {
                FocusScope.of(context)
                    .unfocus(); // 👈 Remove focus and dismiss keyboard
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => DetailScreen()),
                );
              },
              icon: Icon(Icons.favorite, color: Colors.white, size: 30),
            ),
            IconButton(
              onPressed: () {
                FocusScope.of(context)
                    .unfocus(); // 👈 Remove focus and dismiss keyboard
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => DetailScreen()),
                );
              },
              icon: Icon(Icons.shopping_bag, color: Colors.white, size: 30),
            ),
            IconButton(
              onPressed: () {
                FocusScope.of(context)
                    .unfocus(); // 👈 Remove focus and dismiss keyboard
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => DetailScreen()),
                );
              },
              icon: Icon(Icons.person, color: Colors.white, size: 30),
            ),
          ],
        ),
      ),
    );
  }
}
