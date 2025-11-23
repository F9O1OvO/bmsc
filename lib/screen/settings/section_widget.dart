import 'package:flutter/material.dart';

class SectionWidget extends StatelessWidget {
  final String title;
  final Widget child;
  final double fontSize;
  final FontWeight fontWeight;
  final Color color;

  const SectionWidget({
    super.key,
    required this.title,
    required this.child,
    this.fontSize = 14.0,
    this.fontWeight = FontWeight.bold,
    this.color = Colors.grey,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Text(
            title,
            style: TextStyle(
              fontSize: fontSize,
              fontWeight: fontWeight,
              color: color,
            ),
          ),
        ),
        child,
      ],
    );
  }
}
