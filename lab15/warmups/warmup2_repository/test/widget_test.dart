import 'package:flutter_test/flutter_test.dart';
import 'package:warmup2_repository/main.dart';

void main() {
  test('Repository returns data', () async {
    final repository = FakeUserRepository();

    final users = await repository.getUsers();

    expect(users.length, 3);
    expect(users.first, 'Amina');
  });

  test('Repository returns an empty list', () async {
    final repository = FakeUserRepository()..returnEmpty = true;

    final users = await repository.getUsers();

    expect(users, isEmpty);
  });

  test('Repository fails and recovers on retry', () async {
    final repository = FakeUserRepository()..shouldFail = true;

    await expectLater(repository.getUsers(), throwsException);

    final users = await repository.getUsers();

    expect(users.length, 3);
  });

  test('Model handles error and retry states', () async {
    final repository = FakeUserRepository()..shouldFail = true;

    final model = UsersModel(repository);

    final loading = model.load();

    expect(model.status, LoadStatus.loading);

    await loading;

    expect(model.status, LoadStatus.error);

    await model.load();

    expect(model.status, LoadStatus.data);
    expect(model.users.length, 3);

    model.dispose();
  });
}
