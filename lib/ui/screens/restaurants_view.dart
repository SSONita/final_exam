import 'package:flutter/material.dart';
import '../widgets/restaurant_tile.dart';
import '../../models/restaurant.dart';
import '../theme.dart';

class RestaurantsView extends StatefulWidget {
  const RestaurantsView({super.key, required this.restaurants});

  final List<Restaurant> restaurants;

  @override
  State<RestaurantsView> createState() => _RestaurantsViewState();
}

class _RestaurantsViewState extends State<RestaurantsView> {
  bool isChecked = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.main,
        title: const Text('Miam'),
      ),

      body: Padding(
        padding: EdgeInsets.all(8),
        child: Column(
          children: [
            Row(
              children: [
                Checkbox(
                  value: isChecked,
                  onChanged: (bool? newValue) {
                    // setState(() {
                    //   isChecked = newValue!;
                    // });
                  },
                ),
                Text("show only khmer restuarant"),
              ]
            ),
            // ListView.builder(
            //   itemCount: widget.restaurants.length,
            //   itemBuilder: (context, index) {
            //     final restaurant = widget.restaurants;
            //     RestaurantTile(name: restaurant.name);
            //   },
            // ),
      
            RestaurantTile(name: 'Flutter burger'),
            SizedBox(height: 10,),
            RestaurantTile(name: 'Flutter burger'),
            SizedBox(height: 10,),
            RestaurantTile(name: 'Flutter burger'),
          ],
        ),
      ), // YOUR CODE
    );
  }
}
