import 'package:flutter/material.dart';
//import 'package:url_launcher/url_launcher.dart';
import 'food.dart';

class FoodDetail extends StatefulWidget {
  final FoodMenu food;
  const FoodDetail({super.key, required this.food});

  @override
  State<FoodDetail> createState() => _FoodDetailState();
}

class _FoodDetailState extends State<FoodDetail> {
  int quantity = 1; // jumlah pesanan

  // fungsi buka URL di browser
  /* Future<void> _launchUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw Exception("Tidak bisa membuka $url");
    }
  }*/

  @override
  Widget build(BuildContext context) {
    //double totalPrice = widget.food.price * quantity;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.food.name),
        backgroundColor: Colors.orange,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Gambar dari web
            Center(
              child: Image.network(
                widget.food.imageUrls[0],
                // widget.FoodMenu.imageUrls,
                height: 200,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(
                    Icons.fastfood,
                    size: 100,
                    color: Colors.orange,
                  );
                },
              ),
            ),
            const SizedBox(height: 16),

            // Nama Makanan
            Text(
              widget.food.name,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),

            // Kategori dan Harga
            Text(
              "Kategori: ${widget.food.category}",
              style: const TextStyle(fontSize: 16),
            ),

            Text(
              "Bahan: ${widget.food.ingredients}",
              style: const TextStyle(fontSize: 16),
            ),
            Text(
              "lama masak: ${widget.food.cookingTime} menit",
              style: const TextStyle(fontSize: 16),
            ),
            Text(
              "Harga: Rp${widget.food.price}",
              style: const TextStyle(fontSize: 16, color: Colors.red),
            ),
            const SizedBox(height: 8),

            // Bahan
            Text(
              "Bahan: ${widget.food.ingredients}",
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 8),

            // Kalori
            /*Text(
              "Kalori: ${widget.calories} kkal",
              style: const TextStyle(fontSize: 16),
            ),*/
            const SizedBox(height: 16),

            // Link resep
            /*Row(
              children: [
                const Icon(Icons.receipt, color: Colors.green),
                const SizedBox(width: 8),
                InkWell(
                  onTap: () => _launchUrl(widget.food.recipeUrl),
                  child: const Text(
                    "Lihat Resep",
                    style: TextStyle(
                      color: Colors.blue,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),

            // Link toko
            Row(
              children: [
                const Icon(Icons.store, color: Colors.brown),
                const SizedBox(width: 8),
                InkWell(
                  onTap: () => _launchUrl(widget.food.storeUrl),
                  child: const Text(
                    "Beli di Toko",
                    style: TextStyle(
                      color: Colors.blue,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
              ],
            ),*/
            const SizedBox(height: 20),

            // Input jumlah + tombol Checkout
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Input jumlah pesanan
                Row(
                  children: [
                    IconButton(
                      onPressed: () {
                        if (quantity > 1) {
                          setState(() {
                            quantity--;
                          });
                        }
                      },
                      icon: const Icon(Icons.remove_circle, color: Colors.red),
                    ),
                    Text("$quantity", style: const TextStyle(fontSize: 18)),
                    IconButton(
                      onPressed: () {
                        setState(() {
                          quantity++;
                        });
                      },
                      icon: const Icon(Icons.add_circle, color: Colors.green),
                    ),
                  ],
                ),

                // Tombol Checkout
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 12,
                    ),
                  ),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          "Berhasil checkout $quantity item, ${widget.food.name} ",
                        ),
                      ),
                    );
                    Navigator.pop(context);
                  },

                  child: Text("Checkout"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
