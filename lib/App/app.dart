import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/login/view/login_view.dart';
import 'package:flutter_application_1/features/login/viewModel/login_viewmodel.dart';
import 'package:provider/provider.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => LoginModel(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'MVVM',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        home: LoginView()
      ),
    );
  }
}