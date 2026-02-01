import 'package:flutter/material.dart';
import 'package:projeto_fooddelivery/controllers/cart_provider.dart';
import 'package:projeto_fooddelivery/presentation/widgets/my_receipt_content.dart';
import 'package:provider/provider.dart';

class MyReceipt extends StatefulWidget {
  const MyReceipt({super.key});

  @override
  State<MyReceipt> createState() => _MyReceiptState();
}

class _MyReceiptState extends State<MyReceipt> {
  bool showReceipt = false;
  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    return Padding(
      padding: EdgeInsets.only(left: 24, right: 24, top: 48, bottom: 24),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Thank you for your order!",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            SizedBox(height: 24),
            GestureDetector(
              onTap: () {
                setState(() {
                  showReceipt = !showReceipt;
                });
              },
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(
                    color: Theme.of(context).colorScheme.secondary,
                  ),
                  borderRadius: BorderRadius.circular(10),
                ),
                padding: EdgeInsets.all(24),
                child: Text("Receipt here .."),
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AnimatedSwitcher(
                  duration: Duration(milliseconds: 300),
                  child: showReceipt
                      ? MyReceiptContent(cart: cart)
                      : Padding(
                          padding: EdgeInsets.only(top: 12),
                          child: Center(child: Text("Tap to view")),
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
