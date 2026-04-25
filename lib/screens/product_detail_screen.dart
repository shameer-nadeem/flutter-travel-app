import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/product_model.dart';
import '../provider/cart_provider.dart';

class ProductDetailScreen extends StatefulWidget {
  final Product product;
  const ProductDetailScreen({super.key, required this.product});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  int quantity = 1;
  bool isFavourite = false;
  bool showDetail = true;

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [

            // Back and share icons
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Icon(Icons.arrow_back_ios, size: 20),
                  ),
                  Icon(Icons.ios_share, size: 20),
                ],
              ),
            ),

            // Product image
            Container(
              height: 250,
              margin: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Center(
                child: Image.asset(widget.product.image, height: 200, fit: BoxFit.contain),
              ),
            ),

            // Details section
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    // Name and heart
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(widget.product.name, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                        GestureDetector(
                          onTap: () => setState(() => isFavourite = !isFavourite),
                          child: Icon(
                            isFavourite ? Icons.favorite : Icons.favorite_border,
                            color: isFavourite ? Colors.red : Colors.grey,
                          ),
                        ),
                      ],
                    ),

                    Text(widget.product.unit, style: TextStyle(color: Colors.grey)),

                    SizedBox(height: 16),

                    // Quantity and price row
                    Row(
                      children: [
                        // Decrease button
                        GestureDetector(
                          onTap: () => setState(() { if (quantity > 1) quantity--; }),
                          child: Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey.shade300),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(Icons.remove, color: Colors.grey),
                          ),
                        ),

                        SizedBox(width: 16),

                        // Quantity number
                        Container(
                          width: 50,
                          height: 40,
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey.shade300),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Center(
                            child: Text("$quantity", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                          ),
                        ),

                        SizedBox(width: 16),

                        // Increase button
                        GestureDetector(
                          onTap: () => setState(() => quantity++),
                          child: Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey.shade300),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(Icons.add, color: Color(0xFF53B175)),
                          ),
                        ),

                        Spacer(),

                        // Price
                        Text(
                          "\$${(widget.product.price * quantity).toStringAsFixed(2)}",
                          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),

                    SizedBox(height: 16),
                    Divider(),

                    // Product Detail section
                    GestureDetector(
                      onTap: () => setState(() => showDetail = !showDetail),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Product Detail", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                          Icon(showDetail ? Icons.keyboard_arrow_down : Icons.keyboard_arrow_right),
                        ],
                      ),
                    ),

                    if (showDetail)
                      Padding(
                        padding: EdgeInsets.only(top: 8),
                        child: Text(widget.product.description, style: TextStyle(color: Colors.grey, height: 1.5)),
                      ),

                    Divider(),

                    // Nutritions row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Nutritions", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                        Row(
                          children: [
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: Colors.grey.shade200,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text("100gr", style: TextStyle(fontSize: 12)),
                            ),
                            SizedBox(width: 8),
                            Icon(Icons.arrow_forward_ios, size: 14),
                          ],
                        ),
                      ],
                    ),

                    Divider(),

                    // Review row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Review", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                        Row(
                          children: [
                            Icon(Icons.star, color: Colors.orange, size: 16),
                            Icon(Icons.star, color: Colors.orange, size: 16),
                            Icon(Icons.star, color: Colors.orange, size: 16),
                            Icon(Icons.star, color: Colors.orange, size: 16),
                            Icon(Icons.star_half, color: Colors.orange, size: 16),
                            SizedBox(width: 8),
                            Icon(Icons.arrow_forward_ios, size: 14),
                          ],
                        ),
                      ],
                    ),

                    SizedBox(height: 20),
                  ],
                ),
              ),
            ),

            // Add to basket button
            Padding(
              padding: EdgeInsets.all(16),
              child: SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: () {
                    for (int i = 0; i < quantity; i++) {
                      cart.addToCart(widget.product);
                    }
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Added to cart!"), backgroundColor: Color(0xFF53B175)),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF53B175),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                  child: Text("Add To Basket", style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}