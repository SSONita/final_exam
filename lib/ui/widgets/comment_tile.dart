import 'package:flutter/material.dart';

class CommentTile extends StatelessWidget {
  final String label;
  final String trend;
  const CommentTile({super.key, required this.label, required this.trend});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      tileColor: Colors.grey.shade300,
      title: Text(label, style: TextStyle(fontSize: 15),),
      trailing: Text(trend)
    );
  }
}
