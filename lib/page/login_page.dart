import 'package:flutter/material.dart';
import '../repositories/auth_repository.dart';
import '../widgets/app_helpers.dart';
import '../page/animes_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _auth = AuthRepository();
  final _userCtrl = TextEditingController();
  final _passCtrl = TextEditingController();

  String? _userError;
  String? _passError;

  @override
  void dispose() {
    _userCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    final username = _userCtrl.text.trim();
    final password = _passCtrl.text.trim();

    setState(() {
      _userError = null;
      _passError = null;
    });

    bool hasError = false;

    if (username.isEmpty) {
      _userError = 'Username tidak boleh kosong';
      hasError = true;
    } else if (username.length < 3) {
      _userError = 'Username minimal 3 karakter';
      hasError = true;
    } else if (username.length > 10) {
      _userError = 'Username maksimal 10 karakter';
      hasError = true;
    }

    if (password.isEmpty) {
      _passError = 'Password (NIM) tidak boleh kosong';
      hasError = true;
    } else if (password != '124230075') {
      _passError = 'Password (NIM) salah';
      hasError = true;
    }

    if (hasError) {
      setState(() {});
      showTopSnackbar(
        context,
        title: 'Validation Error',
        message: _userError ?? _passError ?? 'Periksa kembali inputan Anda',
        success: false,
      );
      return;
    }

    final ok = await _auth.login(username, password);
    if (!mounted) return;

    if (ok) {
      showTopSnackbar(
        context,
        title: 'Success!',
        message: 'Logged in Successfully',
        success: true,
      );
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const AnimePage()),
      );
    } else {
      showTopSnackbar(
        context,
        title: 'Failed!',
        message: 'Gagal login, periksa kembali username & NIM',
        success: false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          child: Card(
            margin: const EdgeInsets.all(24),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('Login',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _userCtrl,
                    decoration: InputDecoration(
                      labelText: 'Username',
                      errorText: _userError,
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _passCtrl,
                    obscureText: true,
                    decoration: InputDecoration(
                      labelText: 'Password',
                      errorText: _passError,
                    ),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _login,
                      child: const Text('Login'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
