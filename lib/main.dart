import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'core/core.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  AppEnvironment.init('prod');

  await initDependencyInjection();

  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late final GoRouter _router;

  @override
  void initState() {
    _router = AppRouter.routes;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(title: 'Teste Linx', debugShowCheckedModeBanner: false, theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true), routerConfig: _router);
  }
}
