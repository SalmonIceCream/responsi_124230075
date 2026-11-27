import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'page/animes_page.dart';
import 'page/login_page.dart';
import 'repositories/auth_repository.dart';
import 'repositories/favourite_repository.dart';
import 'services/notification_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await FavoriteRepository.init();
  await NotificationService.init();

  final loggedIn = await AuthRepository().isLoggedIn();
  runApp(MyApp(home: loggedIn ? const AnimePage() : const LoginPage()));
}

class MyApp extends StatelessWidget {
  final Widget home;

  const MyApp({super.key, required this.home});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Apa sih',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: home,
    );
  }
}
