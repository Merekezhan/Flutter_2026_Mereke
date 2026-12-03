import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/api/api_client.dart';
import '../../core/env.dart';
import '../users/users_model.dart';
import 'about_screen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  Future<void> changeHost() async {
    final api = context.read<ApiClient>();
    final model = context.read<UsersModel>();

    final selected = await showDialog<String>(
      context: context,
      builder: (context) => SimpleDialog(
        title: const Text('Select API host'),
        children: [
          SimpleDialogOption(
            onPressed: () => Navigator.pop(context, Env.host),
            child: const Text('Build default'),
          ),
          SimpleDialogOption(
            onPressed: () => Navigator.pop(
              context,
              'jsonplaceholder.typicode.com',
            ),
            child: const Text('Production'),
          ),
          SimpleDialogOption(
            onPressed: () => Navigator.pop(
              context,
              'example.invalid',
            ),
            child: const Text('Staging (offline test)'),
          ),
        ],
      ),
    );

    if (selected == null || !mounted) return;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('developer_api_host', selected);

    if (!mounted) return;

    setState(() {
      api.host = selected;
    });

    await model.load();
  }

  @override
  Widget build(BuildContext context) {
    final api = context.read<ApiClient>();

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        children: [
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: const Text('About'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute<void>(
                builder: (_) => const AboutScreen(),
              ),
            ),
          ),
          if (kDebugMode)
            ListTile(
              leading: const Icon(Icons.developer_mode),
              title: const Text('Developer: API host'),
              subtitle: Text(api.host),
              onTap: changeHost,
            ),
        ],
      ),
    );
  }
}
