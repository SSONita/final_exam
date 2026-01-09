// YOUR CODE
import 'package:flutter/material.dart';
import '../../models/feedback.dart';

class RestaurantCommentsForm extends StatefulWidget {
  const RestaurantCommentsForm({super.key});

  @override
  State<RestaurantCommentsForm> createState() => _RestaurantCommentsFormState();
}

class _RestaurantCommentsFormState extends State<RestaurantCommentsForm> {
  static const defaultQuantity = 0;
  static const defaultFeedback = 'Any feedback';

  final _quantityController = TextEditingController();
  final _feedbackController = TextEditingController();

  @override
  void initState() {
    super.initState();

    _quantityController.text = defaultQuantity.toString();
    _feedbackController.text = defaultFeedback;
  }

  @override
  void dispose() {
    super.dispose();

    _quantityController.dispose();
    _feedbackController.dispose();
  }

  void onReset() {
    setState(() {
      _quantityController.text = defaultQuantity.toString();
      _feedbackController.text = defaultFeedback;
    });
  }

  void onAdd() {
    final quantity = int.tryParse(_quantityController.text) ?? defaultQuantity;
    final feedback = _feedbackController.text;

    // final newItem = Feedback(
    //   quantity: quantity,
    //   feedback: feedback,
    // );
    //Navigator.pop(context, newItem);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add a new item')),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            DropdownButtonFormField(
              items: [],
              onChanged: (value) => {},
              decoration: const InputDecoration(label: Text('quantity')),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _feedbackController,
              maxLength: 50,
              decoration: const InputDecoration(label: Text('feedback')),
            ),
            ElevatedButton(
                  onPressed: (){},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purple[50],
                    shadowColor: Colors.purple[400]
                  ),
                  child: Text("Comment")
                )
          ],
        ),
      ),
    );
  }
}
