// YOUR CODE
import 'package:final_exam/ui/screens/restaurant_comments_form.dart';
import 'package:final_exam/ui/widgets/chip/restaurant_type_chip.dart';
import 'package:final_exam/ui/widgets/chip/stars_chip.dart';
import 'package:final_exam/ui/widgets/comment_tile.dart';
import 'package:final_exam/ui/widgets/restaurant_tile.dart';
import 'package:flutter/material.dart';

class RestaurantCommentsView extends StatefulWidget {
  const RestaurantCommentsView({super.key});

  @override
  State<RestaurantCommentsView> createState() => _RestaurantCommentsViewState();
}

class _RestaurantCommentsViewState extends State<RestaurantCommentsView> {
  void onAddClicked(BuildContext context) async {
    final newFeedback = await showModalBottomSheet<Feedback>(
      isScrollControlled: false,
      context: context,
      builder: (c) {
        return Center(child: Scaffold(body: RestaurantCommentsForm()));
      },
    );
    // if (newFeedback != null) {
    //   setState(() {
    //     .add(newFeedback);
    //   });
    // }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            padding: EdgeInsets.all(16),
            height: 250,
            decoration: BoxDecoration(color: Colors.blue),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Les croissants de ronan', style: TextStyle(fontSize: 25)),
                Text('Sisowat, Phnom Penh'),
                SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(width: 10),
                    StarsChip(),
                    SizedBox(width: 10),
                    RestaurantTypeChip(),
                  ],
                ),
              ],
            ),
          ),
          // ListView.builder(
          //   itemBuilder: (context, index) {
          //     CommentTile(label: 'this is amazing', trend: '1');
          //   },
          // ),
          Padding(
            padding: EdgeInsets.all(12),
            child: Column(
              children: [
                SizedBox(height: 10),
                CommentTile(label: 'this is amazing', trend: '1'),
                SizedBox(height: 10),
                CommentTile(label: 'this is so good', trend: '1'),
                SizedBox(height: 10),
                CommentTile(label: 'i love the food there', trend: '1'),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          onAddClicked(context);
        },
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(10),
        ),
        child: Icon(Icons.add),
      ),
    );
  }
}
