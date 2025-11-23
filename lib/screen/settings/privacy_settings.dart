import 'package:flutter/material.dart';
import '../../service/shared_preferences_service.dart';

class PrivacySettings extends StatelessWidget {
  const PrivacySettings({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        StatefulBuilder(
          builder: (context, setState) => FutureBuilder<bool>(
            future: SharedPreferencesService.getReadFromClipboard(),
            builder: (context, snapshot) {
              if (!snapshot.hasData) return const SizedBox();
              return SwitchListTile(
                title: const Text('读取剪贴板'),
                secondary: const Icon(Icons.content_paste),
                subtitle: const Text('自动提取剪贴板中的链接'),
                value: snapshot.data!,
                onChanged: (bool value) async {
                  await SharedPreferencesService.setReadFromClipboard(value);
                  setState(() {});
                },
              );
            },
          ),
        ),
      ],
    );
  }
}
