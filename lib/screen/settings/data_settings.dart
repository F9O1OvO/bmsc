import 'package:flutter/material.dart';
import '../../service/shared_preferences_service.dart';

class DataSettings extends StatelessWidget {
  const DataSettings({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        StatefulBuilder(
          builder: (context, setState) => FutureBuilder<bool>(
            future: SharedPreferencesService.getHistoryReported(),
            builder: (context, snapshot) {
              if (!snapshot.hasData) return const SizedBox();
              return SwitchListTile(
                title: const Text('播放记录上报'),
                secondary: const Icon(Icons.history),
                subtitle: const Text('上报记录到 B 站'),
                value: snapshot.data!,
                onChanged: (bool value) async {
                  await SharedPreferencesService.setHistoryReported(value);
                  setState(() {});
                },
              );
            },
          ),
        ),
        StatefulBuilder(
          builder: (context, setState) => FutureBuilder<int>(
            future: SharedPreferencesService.getReportHistoryInterval(),
            builder: (context, snapshot) {
              if (!snapshot.hasData) return const SizedBox();
              return ListTile(
                title: const Text('上报间隔'),
                leading: const Icon(Icons.timer),
                subtitle: Text('${snapshot.data} s'),
                onTap: () async {
                  final controller =
                      TextEditingController(text: snapshot.data.toString());
                  if (!context.mounted) return;
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text('设置上报间隔'),
                      content: Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: controller,
                              keyboardType: TextInputType.number,
                              decoration: const InputDecoration(
                                labelText: '上报间隔',
                                border: OutlineInputBorder(),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          const Text('s'),
                        ],
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text("取消"),
                        ),
                        FilledButton(
                          onPressed: () async {
                            final newValue = int.tryParse(controller.text);
                            if (newValue != null) {
                              await SharedPreferencesService
                                  .setReportHistoryInterval(newValue);
                              if (context.mounted) {
                                Navigator.pop(context);
                                setState(() {});
                              }
                            }
                          },
                          child: const Text("确定"),
                        ),
                      ],
                    ),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}
