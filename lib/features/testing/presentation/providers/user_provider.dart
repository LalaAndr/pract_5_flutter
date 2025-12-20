import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/usecases/load_user_usecase.dart';
import '../../domain/usecases/save_user_usecase.dart';
import '../../../../core/di/service_locator.dart';

part 'user_provider.g.dart';

@riverpod
class UserName extends _$UserName {
  @override
  String build() {
    _loadUserOnStart();
    return 'Пользователь';
  }

  Future<void> _loadUserOnStart() async {
    final loadUseCase = getIt<LoadUserUseCase>();
    final savedName = await loadUseCase();
    if (savedName != null) {
      state = savedName;
    }
  }

  Future<void> update(String newName) async {
    state = newName;
    final saveUseCase = getIt<SaveUserUseCase>();
    await saveUseCase(newName);
  }
}
