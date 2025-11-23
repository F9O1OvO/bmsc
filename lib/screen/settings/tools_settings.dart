import 'package:flutter/material.dart';
import '../playlist_search_screen.dart';

class ToolsSettings extends StatelessWidget {
  const ToolsSettings({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ListTile(
          title: const Text('µº»Î∏Ëµ•'),
          leading: const Icon(Icons.import_export),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute<Widget>(
                  builder: (_) => const PlaylistSearchScreen()),
            );
          },
        ),
      ],
    );
  }
}
