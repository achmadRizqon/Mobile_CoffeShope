import 'package:flutter/material.dart';
import '../models/product.dart';

class CartScreen extends StatefulWidget {
  final List<Product> cartItems;

  CartScreen({required this.cartItems});

  @override
  _CartScreenState createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  List<Product> purchaseHistory = []; // List to store purchase history

  void _showPaymentDialog(BuildContext context) {
    final total = widget.cartItems.fold<double>(
      0,
      (sum, item) => sum + item.price,
    );

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.black,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: Text(
            "Confirm Payment",
            style: TextStyle(color: Colors.orange),
          ),
          content: Text(
            "Do you want to proceed with payment for \$${total.toStringAsFixed(2)}?",
            style: TextStyle(color: Colors.white),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close dialog
              },
              child: Text(
                "Cancel",
                style: TextStyle(color: Colors.red),
              ),
            ),
            TextButton(
              onPressed: () {
                _completePurchase(); // Complete purchase
                Navigator.of(context).pop(); // Close dialog
              },
              child: Text(
                "Confirm",
                style: TextStyle(color: Colors.green),
              ),
            ),
          ],
        );
      },
    );
  }

  void _completePurchase() {
    setState(() {
      purchaseHistory.addAll(widget.cartItems); // Add items to purchase history
      widget.cartItems.clear(); // Clear the cart
    });
    _showSuccessDialog(context); // Show success message
  }

  void _showSuccessDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.black,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: Text(
            "Payment Successful",
            style: TextStyle(color: Colors.green),
          ),
          content: Text(
            "Thank you for your purchase!",
            style: TextStyle(color: Colors.white),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close dialog
              },
              child: Text(
                "OK",
                style: TextStyle(color: Colors.orange),
              ),
            ),
          ],
        );
      },
    );
  }

  void _viewPurchaseHistory() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => PurchaseHistoryScreen(
          purchaseHistory: purchaseHistory,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final total = widget.cartItems.fold<double>(
      0,
      (sum, item) => sum + item.price,
    );

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text(
          "Cart",
          style: TextStyle(color: Colors.orange),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.history, color: Colors.orange),
            onPressed: _viewPurchaseHistory,
          ),
        ],
      ),
      body: widget.cartItems.isEmpty
          ? Center(
              child: Text(
                "Your cart is empty",
                style: TextStyle(color: Colors.white, fontSize: 18),
              ),
            )
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: widget.cartItems.length,
                    itemBuilder: (context, index) {
                      return ListTile(
                        leading: Image.asset(
                          widget.cartItems[index].image,
                          width: 50,
                          height: 50,
                        ),
                        title: Text(
                          widget.cartItems[index].name,
                          style: TextStyle(color: Colors.white),
                        ),
                        subtitle: Text(
                          "${widget.cartItems[index].description} - \$${widget.cartItems[index].price.toStringAsFixed(2)}",
                          style: TextStyle(color: Colors.grey),
                        ),
                        trailing: IconButton(
                          icon: Icon(Icons.delete, color: Colors.red),
                          onPressed: () {
                            setState(() {
                              widget.cartItems.removeAt(index);
                            });
                          },
                        ),
                      );
                    },
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(16.0),
                  decoration: BoxDecoration(
                    color: Colors.grey[900],
                    borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        "Total: \$${total.toStringAsFixed(2)}",
                        style: TextStyle(
                          color: Colors.orange,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: () => _showPaymentDialog(context),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.orange,
                          padding: EdgeInsets.symmetric(vertical: 15),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        child: Text(
                          "Proceed to Payment",
                          style: TextStyle(fontSize: 18, color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}

class PurchaseHistoryScreen extends StatelessWidget {
  final List<Product> purchaseHistory;

  PurchaseHistoryScreen({required this.purchaseHistory});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text(
          "Purchase History",
          style: TextStyle(color: Colors.orange),
        ),
      ),
      body: purchaseHistory.isEmpty
          ? Center(
              child: Text(
                "No purchase history yet.",
                style: TextStyle(color: Colors.white, fontSize: 18),
              ),
            )
          : ListView.builder(
              itemCount: purchaseHistory.length,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: Image.asset(
                    purchaseHistory[index].image,
                    width: 50,
                    height: 50,
                  ),
                  title: Text(
                    purchaseHistory[index].name,
                    style: TextStyle(color: Colors.white),
                  ),
                  subtitle: Text(
                    "${purchaseHistory[index].description} - \$${purchaseHistory[index].price.toStringAsFixed(2)}",
                    style: TextStyle(color: Colors.grey),
                  ),
                );
              },
            ),
    );
  }
}
