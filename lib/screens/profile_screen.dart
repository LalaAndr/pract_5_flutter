import 'package:flutter/material.dart';
import '../state/user_state_provider.dart';
import '../state/user_state.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late TextEditingController _controller;
  UserState? _userState;

  @override
  void initState() {
    super.initState();

    _controller = TextEditingController();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final newState = UserStateProvider.of(context);

    if (_userState != newState) {
      _userState?.removeListener(_onUserStateChanged);
      _userState = newState;
      _controller.text = _userState!.userName;
      _userState!.addListener(_onUserStateChanged);
    }
  }

  void _onUserStateChanged() {
    setState(() {
      if (_userState != null) {
        _controller.text = _userState!.userName;
      }
    });
  }

  @override
  void dispose() {
    _userState?.removeListener(_onUserStateChanged);
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final user = _userState ?? UserStateProvider.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Профиль пользователя"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text(
              "Текущее имя:",
              style: TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 8),
            Text(
              user.userName,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 24),
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: "Новое имя пользователя",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                final text = _controller.text.trim();
                if (text.isEmpty) return;
                user.updateUserName(text);
              },
              child: const Text("Сохранить"),
            ),
          ],
        ),
      ),
    );
  }
}
