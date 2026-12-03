import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

enum LoadStatus { loading, error, empty, data }

abstract class UserRepository {
  Future<List<String>> getUsers();
}

class FakeUserRepository implements UserRepository {
  bool shouldFail = false;
  bool returnEmpty = false;

  @override
  Future<List<String>> getUsers() async {
    await Future<void>.delayed(const Duration(seconds: 1));

    if (shouldFail) {
      shouldFail = false;
      throw Exception('No connection');
    }

    if (returnEmpty) {
      return [];
    }

    return ['Amina', 'Dana', 'Alina'];
  }
}

class UsersModel extends ChangeNotifier {
  UsersModel(this.repository);

  final UserRepository repository;

  LoadStatus status = LoadStatus.loading;
  List<String> users = [];

  Future<void> load() async {
    if (status == LoadStatus.loading && _busy) return;

    _busy = true;
    status = LoadStatus.loading;
    notifyListeners();

    try {
      users = await repository.getUsers();

      status = users.isEmpty ? LoadStatus.empty : LoadStatus.data;
    } catch (_) {
      status = LoadStatus.error;
    } finally {
      _busy = false;
      notifyListeners();
    }
  }

  bool _busy = false;
}

void main() {
  final repository = FakeUserRepository();

  runApp(
    MultiProvider(
      providers: [
        Provider<FakeUserRepository>.value(value: repository),
        ChangeNotifierProvider(create: (_) => UsersModel(repository)..load()),
      ],
      child: const UsersApp(),
    ),
  );
}

class UsersApp extends StatelessWidget {
  const UsersApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Fake Repository',
      theme: ThemeData(colorSchemeSeed: Colors.indigo, useMaterial3: true),
      home: const UsersScreen(),
    );
  }
}

class UsersScreen extends StatelessWidget {
  const UsersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final model = context.watch<UsersModel>();
    final repository = context.read<FakeUserRepository>();

    return Scaffold(
      appBar: AppBar(title: const Text('Fake Repository')),
      body: Column(
        children: [
          const SizedBox(height: 20),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              FilledButton(
                onPressed: model.status == LoadStatus.loading
                    ? null
                    : () {
                        repository.shouldFail = false;
                        repository.returnEmpty = false;
                        model.load();
                      },
                child: const Text('Load data'),
              ),
              FilledButton.tonal(
                onPressed: model.status == LoadStatus.loading
                    ? null
                    : () {
                        repository.returnEmpty = false;
                        repository.shouldFail = true;
                        model.load();
                      },
                child: const Text('Simulate error'),
              ),
              OutlinedButton(
                onPressed: model.status == LoadStatus.loading
                    ? null
                    : () {
                        repository.shouldFail = false;
                        repository.returnEmpty = true;
                        model.load();
                      },
                child: const Text('Empty list'),
              ),
            ],
          ),
          const Divider(height: 40),
          Expanded(
            child: switch (model.status) {
              LoadStatus.loading => const Center(
                child: CircularProgressIndicator(),
              ),
              LoadStatus.error => Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.wifi_off, size: 64),
                    const SizedBox(height: 16),
                    const Text('No connection'),
                    const SizedBox(height: 16),
                    FilledButton(
                      onPressed: model.load,
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              ),
              LoadStatus.empty => const Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.inbox_outlined, size: 64),
                    SizedBox(height: 16),
                    Text('No users found'),
                  ],
                ),
              ),
              LoadStatus.data => ListView.builder(
                itemCount: model.users.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: const CircleAvatar(child: Icon(Icons.person)),
                    title: Text(model.users[index]),
                  );
                },
              ),
            },
          ),
        ],
      ),
    );
  }
}
