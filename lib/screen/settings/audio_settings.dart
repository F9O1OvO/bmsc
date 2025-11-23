import 'package:flutter/material.dart';
import '../../service/shared_preferences_service.dart';

class AudioSettings extends StatelessWidget {
  const AudioSettings({super.key});

  @override
  Widget build(BuildContext context) {
    return StatefulBuilder(
      builder: (context, setState) => FutureBuilder<bool>(
        future: SharedPreferencesService.getHiResFirst(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const SizedBox();
          return SwitchListTile(
            title: const Text('高音质'),
            secondary: const Icon(Icons.music_note),
            subtitle: const Text('优先选择 Hi-Res 无损音质'),
            value: snapshot.data!,
            onChanged: (bool value) async {
              await SharedPreferencesService.setHiResFirst(value);
              setState(() {});
            },
          );
        },
      ),
    );
  }
}
