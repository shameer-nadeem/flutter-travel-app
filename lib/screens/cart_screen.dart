import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/cart_provider.dart';
import 'order_accepted_screen.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);
    final items = cart.cartItems.entries.toList();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        automaticallyImplyLeading: false,
        title: Text("My Cart", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 20)),
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(),
        ),
      ),
      bottomNavigationBar: Container(
        height: 70,
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [BoxShadow(color: Colors.grey.shade200, blurRadius: 10)],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Column(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(Icons.storefront, color: Colors.grey), Text("Shop", style: TextStyle(color: Colors.grey, fontSize: 11))]),
            Column(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(Icons.search, color: Colors.grey), Text("Explore", style: TextStyle(color: Colors.grey, fontSize: 11))]),
            Column(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(Icons.shopping_cart_outlined, color: Color(0xFF53B175)), Text("Cart", style: TextStyle(color: Color(0xFF53B175), fontSize: 11))]),
            Column(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(Icons.favorite_border, color: Colors.grey), Text("Favourite", style: TextStyle(color: Colors.grey, fontSize: 11))]),
            Column(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(Icons.person_outline, color: Colors.grey), Text("Account", style: TextStyle(color: Colors.grey, fontSize: 11))]),
          ],
        ),
      ),
      body: Column(
        children: [
          // Cart items list
          Expanded(
            child: items.isEmpty
                ? Center(child: Text("Your cart is empty", style: TextStyle(color: Colors.grey)))
                : ListView.separated(
                    padding: EdgeInsets.all(16),
                    itemCount: items.length,
                    separatorBuilder: (_, _) => Divider(),
                    itemBuilder: (context, index) {
                      final product = items[index].key;
                      final qty = items[index].value;

                      return Row(
                        children: [
                          // Product image
                          Image.asset(product.image, width: 70, height: 70, fit: BoxFit.contain),
                          SizedBox(width: 12),

                          // Name and controls
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(product.name, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                                Text(product.unit, style: TextStyle(color: Colors.grey, fontSize: 12)),
                                SizedBox(height: 8),
                                Row(
                                  children: [
                                    // Decrease
                                    GestureDetector(
                                      onTap: () => cart.decrease(product),
                                      child: Container(
                                        width: 36,
                                        height: 36,
                                        decoration: BoxDecoration(
                                          border: Border.all(color: Colors.grey.shade300),
                                          borderRadius: BorderRadius.circular(10),
                                        ),
                                        child: Icon(Icons.remove, size: 16, color: Colors.grey),
                                      ),
                                    ),

                                    SizedBox(width: 12),
                                    Text("$qty", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                                    SizedBox(width: 12),

                                    // Increase
                                    GestureDetector(
                                      onTap: () => cart.increase(product),
                                      child: Container(
                                        width: 36,
                                        height: 36,
                                        decoration: BoxDecoration(
                                          border: Border.all(color: Colors.grey.shade300),
                                          borderRadius: BorderRadius.circular(10),
                                        ),
                                        child: Icon(Icons.add, size: 16, color: Color(0xFF53B175)),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),

                          // Price and remove
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              GestureDetector(
                                onTap: () => cart.removeFromCart(product),
                                child: Icon(Icons.close, color: Colors.grey, size: 18),
                              ),
                              SizedBox(height: 16),
                              Text(
                                "\$${(product.price * qty).toStringAsFixed(2)}",
                                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                              ),
                            ],
                          ),
                        ],
                      );
                    },
                  ),
          ),

          // Checkout button
          Padding(
            padding: EdgeInsets.all(16),
            child: SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => const OrderAcceptedScreen()));
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF53B175),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(width: 8),
                    Text("Go to Checkout", style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.green.shade700,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text("\$${cart.totalPrice.toStringAsFixed(2)}", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}