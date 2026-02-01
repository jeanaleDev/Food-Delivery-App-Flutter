import 'package:flutter/material.dart';
import 'package:projeto_fooddelivery/controllers/cart_provider.dart';
import 'package:projeto_fooddelivery/presentation/pages/home_page.dart';
import 'package:projeto_fooddelivery/presentation/widgets/my_button.dart';
import 'package:projeto_fooddelivery/presentation/widgets/my_receipt.dart';
import 'package:provider/provider.dart';

class DeliveryProgressPage extends StatefulWidget {
  const DeliveryProgressPage({super.key});

  @override
  State<DeliveryProgressPage> createState() => _DeliveryProgressPageState();
}

class _DeliveryProgressPageState extends State<DeliveryProgressPage> {
  @override
  Widget build(BuildContext context) {
    final cart = context.read<CartProvider>();
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Delivery in Progress...",
          style: TextStyle(color: Theme.of(context).colorScheme.inversePrimary),
        ),
      ),
      body: Column(
        children: [
          MyReceipt(),
          Spacer(),
          SizedBox(height: 32),
          MyButton(
            text: "Order more food",
            onTap: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => HomePage()),
                (route) => false,
              );
              cart.clearCart();
            },
          ),
          Spacer(),
        ],
      ),
    );
  }
}
