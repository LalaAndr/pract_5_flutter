import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/models/online_question.dart';
import '../../domain/usecases/calculate_expression_usecase.dart';
import '../../domain/usecases/get_categories_usecase.dart';
import '../../domain/usecases/get_informatics_online_usecase.dart';
import '../../domain/usecases/get_math_online_usecase.dart';
import '../../../../core/di/service_locator.dart';
import '../../domain/usecases/random_expression_usecase.dart';

part 'online_provider.g.dart';

@riverpod
class OnlineTests extends _$OnlineTests {
  @override
  AsyncValue<List<OnlineQuestion>> build() {
    return const AsyncValue.data([]);
  }

  Future<void> loadInformatics() async {
    state = const AsyncValue.loading();
    try {
      final useCase = getIt<GetInformaticsOnlineUseCase>();
      final data = await useCase(amount: 10);
      state = AsyncValue.data(data);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> loadMath() async {
    state = const AsyncValue.loading();
    try {
      final useCase = getIt<GetMathOnlineUseCase>();
      final data = await useCase(amount: 10);
      state = AsyncValue.data(data);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}

@riverpod
class OnlineCategories extends _$OnlineCategories {
  @override
  AsyncValue<List<String>> build() {
    return const AsyncValue.data([]);
  }

  Future<void> load() async {
    state = const AsyncValue.loading();
    try {
      final useCase = getIt<GetCategoriesUseCase>();
      final data = await useCase();
      state = AsyncValue.data(data);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}

@riverpod
class MathCalculations extends _$MathCalculations {
  @override
  AsyncValue<String?> build() => const AsyncValue.data(null);

  Future<void> random() async {
    state = const AsyncValue.loading();
    try {
      final useCase = getIt<RandomExpressionUseCase>();
      final result = await useCase();
      state = AsyncValue.data(result);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> calculate(String expr) async {
    state = const AsyncValue.loading();
    try {
      final useCase = getIt<CalculateExpressionUseCase>();
      final result = await useCase(expr);
      state = AsyncValue.data(result);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}

