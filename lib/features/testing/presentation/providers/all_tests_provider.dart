import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/models/topic.dart';
import 'informatics_provider.dart';
import 'math_provider.dart';

part 'all_tests_provider.g.dart';

@riverpod
List<Topic> allTests(AllTestsRef ref) {
  final inf = ref.watch(informaticsProvider);
  final math = ref.watch(mathProvider);
  return [
    ...inf,
    ...math,
  ];
}
