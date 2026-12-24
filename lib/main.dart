import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/network/api_service.dart';
import 'data/repositories/user_repository.dart';
import 'presentation/bloc/user_bloc.dart';
import 'presentation/screens/user_screen.dart';

void main() {
  final apiService = ApiService();

  final userRepository = UserRepository(apiService: apiService);

  runApp(MyApp(userRepository: userRepository));
}

class MyApp extends StatelessWidget {
  final UserRepository userRepository;

  const MyApp({super.key, required this.userRepository});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'User Listing App',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        scaffoldBackgroundColor: Colors.white,
      ),
      home: BlocProvider(
        create: (context) => UserBloc(userRepository: userRepository),
        child: const UserScreen(),
      ),
    );
  }
}
