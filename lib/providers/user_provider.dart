import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'user_provider.g.dart';

@riverpod
class UserName extends _$UserName {
  @override
  String build() {
    return 'Андрусенко Лада';
  }

  void update(String newName) {
    state = newName;
  }
}
