import 'package:flutter/material.dart';
import 'package:projeto_fooddelivery/controllers/cart_provider.dart';
import 'package:projeto_fooddelivery/data/models/cart_item.dart';
import 'package:projeto_fooddelivery/presentation/widgets/my_quantity_selector.dart';
import 'package:provider/provider.dart';

class MyCartItem extends StatelessWidget {
  final CartItem itemCart;
  const MyCartItem({super.key, required this.itemCart});

  @override
  Widget build(BuildContext context) {
    final cart = context.read<CartProvider>();
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.secondary,
        borderRadius: BorderRadius.circular(10),
      ),
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.network(
                    itemCart.food.imageUrl,
                    height: 100,
                    width: 100,
                    fit: BoxFit.cover,
                  ),
                ),
                SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(itemCart.food.name),
                    Text(
                      "\$${itemCart.food.price}",
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                  ],
                ),
                Spacer(),
                MyQuantitySelector(
                  quantity: itemCart.quantity,
                  food: itemCart.food,
                  onIncrement: () {
                    cart.incrementCart(itemCart);
                  },
                  onDecrement: () {
                    cart.decrementCart(itemCart);
                  },
                ),
              ],
            ),
          ),
          //addons
          SizedBox(
            height: itemCart.selectedAddons.isEmpty ? 0 : 60,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.only(left: 10, right: 10, bottom: 0),
              children: itemCart.selectedAddons
                  .map(
                    (addon) => Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: FilterChip(
                        label: Row(
                          children: [
                            Text(addon.name),
                            Text(" (\$${addon.price.toString()})"),
                          ],
                        ),
                        shape: StadiumBorder(
                          side: BorderSide(
                            color: Theme.of(context).colorScheme.primary,
                          ),
                        ),
                        onSelected: (value) {},
                        backgroundColor: Theme.of(
                          context,
                        ).colorScheme.secondary,
                        labelStyle: TextStyle(
                          color: Theme.of(context).colorScheme.inversePrimary,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }
}
