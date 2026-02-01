import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:projeto_fooddelivery/data/models/food.dart';
import 'package:projeto_fooddelivery/helpers/optmized_image.dart';

class MyFoodTile extends StatelessWidget {
  final Food food;
  final void Function()? onTap;
  const MyFoodTile({super.key, required this.food, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          onTap: onTap,

          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                // food details
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(food.name),
                      Text(
                        '\$${food.price},',
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.primary,
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        food.description,
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.inversePrimary,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 14),
                Hero(
                  tag: food.imageUrl,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: CachedNetworkImage(
                      imageUrl: OptimizedImage.optImage(food.imageUrl),
                      height: 70,
                      width: 70,
                      fit: BoxFit.cover,
                      placeholder: (_, _) => SizedBox(
                        height: 70,
                        width: 70,
                        child: Center(
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                      ),
                    ),
                    // child: Image.network(
                    //   food.imageUrl,
                    //   height: 70,
                    //   width: 70,
                    //   fit: BoxFit.cover,
                    //   loadingBuilder: (context, child, loadingProgress) {
                    //     if (loadingProgress == null) return child;
                    //     return Center(child: CircularProgressIndicator());
                    //   },
                    //   errorBuilder: (_, _, _) => Icon(Icons.image_not_supported),
                    // ),
                  ),
                ),
              ],
            ),
          ),
        ),
        Divider(
          color: Theme.of(context).colorScheme.tertiary,
          indent: 25,
          endIndent: 25,
        ),
      ],
    );
  }
}
