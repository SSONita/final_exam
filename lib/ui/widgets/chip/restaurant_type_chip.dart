// Widget to disaply a restaurant type chip
import 'package:final_exam/ui/widgets/chip/stars_chip.dart';
import 'package:flutter/material.dart';

class RestaurantTypeChip extends StatelessWidget {
  const RestaurantTypeChip({super.key});

  @override
  Widget build(BuildContext context) {
    return Chip(
        label: Text("Khmer", style: TextStyle(color: Colors.white),),
        backgroundColor: Colors.blue,
      );
  }
}
