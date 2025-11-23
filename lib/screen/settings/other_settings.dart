import 'package:flutter/material.dart';
import '../about_screen.dart';

class OtherSettings extends StatelessWidget {
  const OtherSettings({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ListTile(
          title: const Text('¹ØÓÚ'),
          leading: const Icon(Icons.info_outline),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute<Widget>(builder: (_) => const AboutScreen()),
            );
          },
        ),
      ],
    );
  }
}
