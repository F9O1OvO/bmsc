import 'package:flutter/material.dart';
import 'settings/account_settings.dart';
import 'settings/audio_settings.dart';
import 'settings/playback_settings.dart';
import 'settings/data_settings.dart';
import 'settings/download_settings.dart';
import 'settings/cache_settings.dart';
import 'settings/display_settings.dart';
import 'settings/tools_settings.dart';
import 'settings/other_settings.dart';
import 'settings/privacy_settings.dart';
import 'settings/section_widget.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('设置'),
      ),
      body: ListView(
        children: const [
          SectionWidget(
            title: '账号',
            child: AccountSettings(),
          ),
          SectionWidget(
            title: '音质',
            child: AudioSettings(),
          ),
          SectionWidget(
            title: '播放',
            child: PlaybackSettings(),
          ),
          SectionWidget(
            title: '数据',
            child: DataSettings(),
          ),
          SectionWidget(
            title: '下载',
            child: DownloadSettings(),
          ),
          SectionWidget(
            title: '缓存',
            child: CacheSettings(),
          ),
          SectionWidget(
            title: '显示',
            child: DisplaySettings(),
          ),
          SectionWidget(
            title: '隐私',
            child: PrivacySettings(),
          ),
          SectionWidget(
            title: '工具',
            child: ToolsSettings(),
          ),
          SectionWidget(
            title: '其他',
            child: OtherSettings(),
          ),
        ],
      ),
    );
  }
}
