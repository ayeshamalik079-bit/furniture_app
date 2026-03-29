import 'package:flutter/material.dart';
import 'package:furniture_store/sofas_screen.dart';

import 'BedsScreen.dart';

class MainScreenWidget extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return _MainScreenWidget();
  }
}

class _MainScreenWidget extends State<MainScreenWidget> {
  List<String> categories = [
    "Sofas",
    "Tables",
    "Chairs",
    "Beds",
    "Lamps",
  ];
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              children: [
                Text(
                  "FURNICO",
                  style: TextStyle(
                    color: Colors.brown,
                    backgroundColor: Colors.white70,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  "Premium Furniture",
                  style: TextStyle(color: Colors.brown, fontSize: 10),
                ),
              ],
            ),
            Container(
              color: Colors.white70.withOpacity(0.5),
              child: IconButton(
                onPressed: () {},
                icon: Icon(Icons.menu),
                color: Colors.brown,
              ),
            ),
          ],
        ),

        backgroundColor: Colors.white70,
      ),

      //for whole screen
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(18.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //first child is hero/banner section
              Container(
                width: 900,
                height: 200,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  image: DecorationImage(
                    image: NetworkImage(
                      'data:image/jpeg;base64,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',
                    ),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    gradient: LinearGradient(
                      colors: [
                        Colors.black.withOpacity(0.60),
                        Colors.transparent,
                      ],
                    ),
                  ),
                  alignment: Alignment.bottomLeft,
                  padding: const EdgeInsets.only(bottom: 20, left: 20),
                  child: Text(
                    'Design Your \nDream Space',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              //to add space
              //SizedBox(height: 30),



              //Second child to add search bar
              Container(
                margin: EdgeInsets.only(top: 30),
                width: double.infinity,
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.blueGrey.shade100.withOpacity(0.5),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: TextField(
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    hintText: "Search",
                    prefixIcon: Icon(color: Colors.brown, Icons.search),
                    hintStyle: TextStyle(color: Colors.brown),
                  ),
                ),
              ),

              SizedBox(height: 20),

              //Third child to add list of categories container
              Container(
                height: 50,
                color: Colors.white,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: categories.length,
                  itemBuilder: (context, index) {
                    return Container(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          "${categories[index]}",
                          style: TextStyle(color: Colors.brown),
                        ),
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: 20),

              //4th child for categories
              //4th child for categories
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Sofas Container
                  InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => SofasScreen(),
                        ),
                      );
                    },
                    child: Container(
                      width: 150,
                      decoration: BoxDecoration(
                        color: Colors.blueGrey.shade100,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      height: 230,
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Container(
                              height: 120,
                              width: 150,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(17),
                                image: DecorationImage(
                                  image: NetworkImage(
                                    'https://images.unsplash.com/photo-1555041469-a586c61ea9bc?w=300',
                                  ),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          ),
                          Text(
                            "Sofas",
                            style: TextStyle(
                              color: Colors.brown,
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                          Text(
                            "Premium Collection",
                            style: TextStyle(
                              color: Colors.brown,
                              fontSize: 10,
                            ),
                          ),

                        ],
                      ),
                    ),
                  ),

                  // Beds Container
                  InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => BedsScreen(),
                        ),
                      );
                    },
                    child: Container(
                      width: 150,
                      decoration: BoxDecoration(
                        color: Colors.blueGrey.shade100,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      height: 230,
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Container(
                              height: 120,
                              width: 150,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(17),
                                image: DecorationImage(
                                  image: NetworkImage(
                                    'https://images.unsplash.com/photo-1505693416388-ac5ce068fe85?w=300',
                                  ),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          ),
                          Text(
                            "Beds",
                            style: TextStyle(
                              color: Colors.brown,
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                          Text(
                            "Luxury Sleep",
                            style: TextStyle(
                              color: Colors.brown,
                              fontSize: 10,
                            ),
                          ),

                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
