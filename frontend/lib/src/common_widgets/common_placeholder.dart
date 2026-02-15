import 'package:flutter/material.dart';

class CommonPlaceholder extends StatelessWidget {
  const CommonPlaceholder({super.key, required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Center(child: Text(label));
  }
}
