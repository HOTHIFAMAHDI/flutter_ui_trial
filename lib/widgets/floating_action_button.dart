import 'package:flutter/material.dart';

class CustomFloatingActionButton extends StatelessWidget {
  const CustomFloatingActionButton({super.key});

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      onPressed: () {
        // Add your onPressed code here!
      },
      backgroundColor: Theme.of(context).colorScheme.primary,
      child: Icon(Icons.phone, color: Theme.of(context).colorScheme.onPrimary),
    );
  }
}
