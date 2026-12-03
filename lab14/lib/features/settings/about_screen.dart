import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../../core/env.dart';
import '../../core/api/api_client.dart';
import 'package:provider/provider.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final api = context.read<ApiClient>();

    final mode = kReleaseMode
        ? 'release'
        : kProfileMode
            ? 'profile'
            : 'debug';

    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: FutureBuilder<PackageInfo>(
        future: PackageInfo.fromPlatform(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(
              child: Text('Unable to load package information'),
            );
          }

          if (!snapshot.hasData) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          final info = snapshot.data!;

          return ListView(
            children: [
              const SizedBox(height: 30),
              const Icon(
                Icons.people_alt_rounded,
                size: 90,
                color: Colors.indigo,
              ),
              const Center(
                child: Text(
                  'Users',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              ListTile(
                leading: const Icon(Icons.info_outline),
                title: const Text('Version'),
                subtitle: Text(
                  '${info.version} (${info.buildNumber})',
                ),
              ),
              ListTile(
                leading: const Icon(Icons.build),
                title: const Text('Build mode'),
                subtitle: Text(mode),
              ),
              const ListTile(
                leading: Icon(Icons.settings),
                title: Text('Environment'),
                subtitle: Text(Env.name),
              ),
              const ListTile(
                leading: Icon(Icons.cloud),
                title: Text('API host'),
                subtitle: Text(Env.host),
              ),
              if (api.host != Env.host)
                ListTile(
                  title: const Text('Active API host'),
                  subtitle: Text(api.host),
                ),
              ListTile(
                leading: const Icon(Icons.description),
                title: const Text('Open source licenses'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => showLicensePage(
                  context: context,
                  applicationName: 'Users',
                  applicationVersion: '${info.version} (${info.buildNumber})',
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
