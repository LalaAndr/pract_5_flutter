import 'package:flutter/widgets.dart';
import 'user_state.dart';

class UserStateProvider extends StatefulWidget {
  final Widget child;
  const UserStateProvider({super.key, required this.child});

  @override
  State<UserStateProvider> createState() => _UserStateProviderState();

  static UserState of(BuildContext context) {
    final inherited = context
        .dependOnInheritedWidgetOfExactType<_UserStateInherited>();
    assert(inherited != null, "UserStateProvider не найден");
    return inherited!.state;
  }
}

class _UserStateProviderState extends State<UserStateProvider> {
  final UserState state = UserState();

  @override
  Widget build(BuildContext context) {
    return _UserStateInherited(
      state: state,
      child: widget.child,
    );
  }
}

class _UserStateInherited extends InheritedWidget {
  final UserState state;
  const _UserStateInherited({
    required super.child,
    required this.state,
  });

  @override
  bool updateShouldNotify(_UserStateInherited oldWidget) =>
      state != oldWidget.state;
}
