import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/product_model.dart';
import '../provider/cart_provider.dart';
import 'cart_screen.dart';
import 'product_detail_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static final List<Product> products = [
    Product(name: "Organic Bananas", unit: "7pcs, Price", price: 4.99, image: "assets/images/banana.png", description: "Fresh organic bananas, rich in potassium and natural energy."),
    Product(name: "Red Apple", unit: "1kg, Price", price: 4.99, image: "assets/images/apple.png", description: "Apples Are Nutritious. Apples May Be Good For Weight Loss. Apples May Be Good For Your Heart."),
    Product(name: "Bell Pepper Red", unit: "1kg, Price", price: 4.99, image: "assets/images/pepper.png", description: "Fresh red bell peppers, great for cooking and salads."),
    Product(name: "Egg Chicken Red", unit: "4pcs, Price", price: 1.99, image: "assets/images/eggs.png", description: "Farm fresh chicken eggs, rich in protein."),
    Product(name: "Ginger", unit: "250gm, Price", price: 2.99, image: "assets/images/ginger.png", description: "Fresh ginger root, great for cooking and health."),
  ];

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);

    return Scaffold(
      backgroundColor: Colors.white,

      bottomNavigationBar: Container(
        height: 70,
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [BoxShadow(color: Colors.grey.shade200, blurRadius: 10)],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            // Shop (active)
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.storefront, color: Color(0xFF53B175)),
                Text("Shop", style: TextStyle(color: Color(0xFF53B175), fontSize: 11)),
              ],
            ),
            // Explore
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.search, color: Colors.grey),
                Text("Explore", style: TextStyle(color: Colors.grey, fontSize: 11)),
              ],
            ),
            // Cart
            GestureDetector(
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CartScreen())),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Stack(
                    children: [
                      Icon(Icons.shopping_cart_outlined, color: Colors.grey),
                      if (cart.itemCount > 0)
                        Positioned(
                          right: 0,
                          top: 0,
                          child: Container(
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: Color(0xFF53B175),
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                    ],
                  ),
                  Text("Cart", style: TextStyle(color: Colors.grey, fontSize: 11)),
                ],
              ),
            ),
            // Favourite
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.favorite_border, color: Colors.grey),
                Text("Favourite", style: TextStyle(color: Colors.grey, fontSize: 11)),
              ],
            ),
            // Account
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.person_outline, color: Colors.grey),
                Text("Account", style: TextStyle(color: Colors.grey, fontSize: 11)),
              ],
            ),
          ],
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // Location
              Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.location_on, size: 16),
                    SizedBox(width: 4),
                    Text("Dhaka, Banassre", style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
                  ],
                ),
              ),

              SizedBox(height: 16),

              // Search bar
              Container(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    Icon(Icons.search, color: Colors.grey),
                    SizedBox(width: 8),
                    Text("Search Store", style: TextStyle(color: Colors.grey)),
                  ],
                ),
              ),

              SizedBox(height: 16),

              // Banner
              Container(
                height: 115,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  image: DecorationImage(
                    image: AssetImage("assets/images/banner.png"),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Padding(
                  padding: EdgeInsets.only(left: 120),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Fresh Vegetables", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      Text("Get Up To 40% OFF", style: TextStyle(color: Color(0xFF53B175), fontSize: 13)),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 20),

              // Exclusive Offer
              _sectionHeader("Exclusive Offer"),
              SizedBox(height: 12),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _productCard(context, products[0]),
                    SizedBox(width: 12),
                    _productCard(context, products[1]),
                  ],
                ),
              ),

              SizedBox(height: 20),

              // Best Selling
              _sectionHeader("Best Selling"),
              SizedBox(height: 12),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _productCard(context, products[2]),
                    SizedBox(width: 12),
                    _productCard(context, products[3]),
                  ],
                ),
              ),

              SizedBox(height: 20),

              // Groceries
              _sectionHeader("Groceries"),
              SizedBox(height: 12),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _productCard(context, products[4]),
                    SizedBox(width: 12),
                    _productCard(context, products[2]),
                  ],
                ),
              ),

              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  // Section header widget
  Widget _sectionHeader(String title) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        Text("See all", style: TextStyle(color: Color(0xFF53B175))),
      ],
    );
  }

  // Product card widget
  Widget _productCard(BuildContext context, Product product) {
    final cart = Provider.of<CartProvider>(context);
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => ProductDetailScreen(product: product)),
      ),
      child: Container(
        width: 175,
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade200),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Image.asset(product.image, height: 100, fit: BoxFit.contain),
            ),
            SizedBox(height: 8),
            Text(product.name, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
            Text(product.unit, style: TextStyle(color: Colors.grey, fontSize: 12)),
            SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("\$${product.price.toStringAsFixed(2)}", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                GestureDetector(
                  onTap: () => cart.addToCart(product),
                  child: Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: Color(0xFF53B175),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(Icons.add, color: Colors.white),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}