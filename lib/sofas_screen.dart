import 'package:flutter/material.dart';

class SofasScreen extends StatefulWidget {
  const SofasScreen({super.key});

  @override
  State<SofasScreen> createState() => _SofasScreenState();
}

class _SofasScreenState extends State<SofasScreen> {
  final List<Map<String, String>> sofaList = [
    {
      'name': 'Modern Sofa',
      'price': '299',
      'image': 'https://images.unsplash.com/photo-1555041469-a586c61ea9bc?w=300',
    },
    {
      'name': 'Classic Sofa',
      'price': '399',
      'image': 'https://images.unsplash.com/photo-1493663284031-b7e3aefcae8e?w=300',
    },
    {
      'name': 'Luxury Sofa',
      'price': '499',
      'image': 'https://images.unsplash.com/photo-1540574163026-643ea20ade25?w=300',
    },
    {
      'name': 'Corner Sofa',
      'price': '599',
      'image': 'https://images.unsplash.com/photo-1506439773649-6e0eb8cfb237?w=300',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white70,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.brown),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Sofas',
          style: TextStyle(
            color: Colors.brown,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: GridView.builder(
        padding: EdgeInsets.all(16),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 14,
          mainAxisSpacing: 14,
          childAspectRatio: 0.75,
        ),
        itemCount: sofaList.length,
        itemBuilder: (context, index) {
          return Container(
            decoration: BoxDecoration(
              color: Colors.blueGrey.shade100,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    height: 120,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      image: DecorationImage(
                        image: NetworkImage(sofaList[index]['image']!),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                Text(
                  sofaList[index]['name']!,
                  style: TextStyle(
                    color: Colors.brown,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                SizedBox(height: 6),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            "\$",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.brown,
                            ),
                          ),
                          SizedBox(width: 4),
                          Text(
                            sofaList[index]['price']!,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.brown,
                            ),
                          ),
                        ],
                      ),
                      Container(
                        alignment: Alignment.center,
                        width: 28,
                        height: 28,
                        decoration: BoxDecoration(
                          color: Colors.brown,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          "+",
                          style: TextStyle(
                            fontSize: 20,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}