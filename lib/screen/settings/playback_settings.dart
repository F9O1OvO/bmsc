import 'package:flutter/material.dart';
import '../../service/shared_preferences_service.dart';
import '../../service/audio_service.dart';

class PlaybackSettings extends StatelessWidget {
  const PlaybackSettings({super.key});

  @override
  Widget build(BuildContext context) {
    return StatefulBuilder(
      builder: (context, setState) => FutureBuilder<bool>(
        future: SharedPreferencesService.getReactToInterruption(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const SizedBox();
          return SwitchListTile(
            title: const Text('忽略中断'),
            secondary: const Icon(Icons.headset),
            subtitle: const Text('允许与其他应用同时播放'),
            value: !snapshot.data!,
            onChanged: (bool value) async {
              await SharedPreferencesService.setReactToInterruption(!value);
              (await AudioService.instance).setInterrupHandler(!value);
              setState(() {});
            },
          );
        },
      ),
    );
  }
}
