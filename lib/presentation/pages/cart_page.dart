import 'package:flutter/material.dart';
import 'package:projeto_fooddelivery/controllers/cart_provider.dart';
import 'package:projeto_fooddelivery/presentation/pages/payment_page.dart';
import 'package:projeto_fooddelivery/presentation/widgets/my_button.dart';
import 'package:projeto_fooddelivery/presentation/widgets/my_cart_item.dart';
import 'package:provider/provider.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Cart",
          style: TextStyle(color: Theme.of(context).colorScheme.inversePrimary),
        ),
        actions: [
          IconButton(
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: Text("Are you sure you want to clear the cart?"),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: Text("Cancel"),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                        cart.clearCart();
                      },
                      child: Text("yes"),
                    ),
                  ],
                ),
              );
            },
            icon: Icon(
              Icons.delete,
              color: Theme.of(context).colorScheme.inversePrimary,
            ),
          ),
        ],
      ),
      body: cart.items.isEmpty
          ? Center(child: Text("No items added"))
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: cart.items.length,
                    itemBuilder: (context, index) {
                      final i = cart.items[index];
                      return MyCartItem(itemCart: i);
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: MyButton(
                    text: "Go to checkout",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => PaymentPage()),
                      );
                    },
                  ),
                ),
              ],
            ),
    );
  }
}
