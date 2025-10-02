import 'package:flutter/material.dart';
import 'package:flutter_application_1/food_detail.dart';
//import 'package:flutter_application_1/vehicleDetail.dart';
import 'login_page.dart';
import 'food.dart';

class HomePage extends StatelessWidget {
  final String username; //  yang menerima username dari login

  const HomePage({super.key, required this.username});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        backgroundColor: Colors.orange,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              // bagian logout kembali ke login
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const LoginPage()),
              );
            },
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              "Selamat datang, $username ",
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.red,
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: foodMenuList.length,
              itemBuilder: (context, index) {
                final FoodMenu = foodMenuList[index];
                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  child: ListTile(
                    leading:
                        // Text(FoodMenu.imageUrls[0]),
                        Image.network(
                          FoodMenu.imageUrls[0],
                          width: 60,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return const Icon(
                              Icons.fastfood,
                              size: 40,
                              color: Colors.red,
                            );
                          },
                        ),
                    title: Text(FoodMenu.name),
                    subtitle: Text("${FoodMenu.category} - ${FoodMenu.price}"),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => FoodDetail(food: FoodMenu),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
