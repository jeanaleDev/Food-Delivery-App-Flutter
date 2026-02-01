import 'package:flutter/material.dart';
import 'package:projeto_fooddelivery/controllers/cart_provider.dart';

class MyReceiptContent extends StatelessWidget {
  final CartProvider cart;
  const MyReceiptContent({super.key, required this.cart});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: Theme.of(context).colorScheme.secondary),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 10),
            Text("Here's your Receipt", style: TextStyle(fontSize: 14)),
            SizedBox(height: 10),

            Text(
              DateTime.now().toString().substring(0, 16),
              style: TextStyle(fontSize: 12),
            ),
            Text("--------------------"),

            // Divider(color: Theme.of(context).colorScheme.tertiary),
            ...cart.items.map((item) {
              return Padding(
                padding: EdgeInsets.only(bottom: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "${item.quantity} x ${item.food.name} - \$${item.food.price}",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    if (item.selectedAddons.isNotEmpty)
                      Padding(
                        padding: EdgeInsets.only(left: 8, top: 4),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: item.selectedAddons
                              .map(
                                (addon) => Text(
                                  "Add-ons: ${addon.name} (\$${addon.price})",
                                  style: TextStyle(fontSize: 12),
                                ),
                              )
                              .toList(),
                        ),
                      ),
                  ],
                ),
              );
            }),
            Text("--------------------"),

            // Divider(color: Theme.of(context).colorScheme.tertiary),
            Text(
              "Total Items: ${cart.items.length}",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 4),
            Text(
              "Total Price: \$${cart.totalPrice.toStringAsFixed(2)}",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
