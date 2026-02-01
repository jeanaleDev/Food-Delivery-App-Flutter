import 'package:flutter/material.dart';
import 'package:projeto_fooddelivery/data/models/food.dart';
import 'package:projeto_fooddelivery/controllers/restaurant_provider.dart';
import 'package:projeto_fooddelivery/presentation/pages/detail_page.dart';
import 'package:projeto_fooddelivery/presentation/widgets/my_current_location.dart';
import 'package:projeto_fooddelivery/presentation/widgets/my_description_box.dart';
import 'package:projeto_fooddelivery/presentation/widgets/my_drawer.dart';
import 'package:projeto_fooddelivery/presentation/widgets/my_food_tile.dart';
import 'package:projeto_fooddelivery/presentation/widgets/my_sliver_appbar.dart';
import 'package:projeto_fooddelivery/presentation/widgets/my_tab_bar.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

//vsync exige usar with singletickerproviderstatemixin
class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  late TabController _tabcontroller;

  @override
  void initState() {
    super.initState();
    _tabcontroller = TabController(
      length: FoodCategory.values.length,
      vsync: this,
    );
  }

  @override
  void dispose() {
    _tabcontroller.dispose();
    super.dispose();
  }

  List<Food> _filterMenuCategory(FoodCategory category, List<Food> fullMenu) {
    return fullMenu.where((food) => food.category == category).toList();
  }

  List<Widget> _getFoodCategory(List<Food> fullMenu) {
    return FoodCategory.values.map((category) {
      //get category menu
      List<Food> categoryMenu = _filterMenuCategory(category, fullMenu);
      return ListView.builder(
        itemCount: categoryMenu.length,
        // shrinkWrap: true,
        // physics: NeverScrollableScrollPhysics(),
        padding: EdgeInsets.zero,
        itemBuilder: (context, index) {
          //get individual food
          final food = categoryMenu[index];
          //return food tile UI
          return MyFoodTile(
            food: food,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => DetailPage(food: food)),
            ),
          );
        },
      );
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: MyDrawer(),
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) => [
          MySliverAppbar(
            title: (MyTabBar(tabController: _tabcontroller)),

            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Divider(
                  indent: 25,
                  endIndent: 25,
                  color: Theme.of(context).colorScheme.secondary,
                ),
                //my current location
                MyCurrentLocation(),

                //description box
                MyDescriptionBox(),
              ],
            ),
          ),
        ],
        body: Consumer<RestaurantProvider>(
          builder: (context, restaurant, child) => TabBarView(
            controller: _tabcontroller,
            children: _getFoodCategory(restaurant.menu),
          ),
        ),
      ),
    );
  }
}
