import 'package:bmsc/service/bilibili_service.dart';
import 'package:flutter/material.dart';
import '../../service/shared_preferences_service.dart';
import '../../database_manager.dart';
import '../login_screen.dart';

class AccountSettings extends StatelessWidget {
  const AccountSettings({super.key});

  @override
  Widget build(BuildContext context) {
    return StatefulBuilder(builder: (context, setState) {
      return FutureBuilder<BilibiliService?>(
        future: BilibiliService.instance,
        builder: (context, snapshot) {
          final bs = snapshot.data;
          final myInfo = bs?.myInfo;
          final isLoggedIn = myInfo != null && myInfo.mid != 0;
          final username = myInfo?.name;
          return ListTile(
            title: Text(isLoggedIn ? '退出登录' : '登录'),
            subtitle: Text(isLoggedIn ? '当前已登录: $username' : '点击登录账号'),
            leading: Icon(isLoggedIn ? Icons.logout : Icons.login),
            onTap: () {
              if (isLoggedIn) {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text('退出登录'),
                    content: const Text('确定要退出登录吗？'),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('取消'),
                      ),
                      FilledButton(
                        onPressed: () async {
                          await bs?.logout();
                          await DatabaseManager.cacheFavList([]);
                          if (context.mounted) {
                            Navigator.pop(context);
                            Navigator.pop(context, true);
                          }
                        },
                        child: const Text('确定'),
                      ),
                    ],
                  ),
                );
              } else {
                Navigator.push<bool>(
                  context,
                  MaterialPageRoute<bool>(builder: (_) => const LoginScreen()),
                ).then((value) async {
                  if (value == true) {
                    if (context.mounted) {
                      Navigator.pop(context, true);
                    }
                  }
                });
              }
            },
          );
        },
      );
    });
  }
}
