import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/env.dart';
import 'core/api/api_client.dart';
import 'features/users/fake_user_repository.dart';
import 'features/users/user_repository.dart';
import 'features/users/users_model.dart';
import 'features/users/users_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final api = ApiClient(host: Env.host);

  if (kDebugMode) {
    final prefs = await SharedPreferences.getInstance();
    api.host = prefs.getString('developer_api_host') ?? Env.host;
  }

  final UserRepository repo =
      Env.useFakes ? FakeUserRepository() : HttpUserRepository(api);

  final model = UsersModel(repo)..load();

  runApp(
    MultiProvider(
      providers: [
        Provider<ApiClient>.value(value: api),
        ChangeNotifierProvider<UsersModel>.value(
          value: model,
        ),
      ],
      child: const Practice13App(),
    ),
  );
}

class Practice13App extends StatelessWidget {
  const Practice13App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Users',
      theme: ThemeData(
        colorSchemeSeed: Colors.indigo,
        useMaterial3: true,
      ),
      home: const UsersScreen(),
    );
  }
}
