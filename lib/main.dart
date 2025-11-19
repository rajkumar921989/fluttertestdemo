import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/dio_client.dart';
import 'data/repository/user_repository.dart';
import 'presentation/bloc/user_bloc.dart';
import 'presentation/screens/user_screen.dart';

void main() {
  final dio = DioClient();
  final repository = UserRepository(dio);

  runApp(MyApp(repository: repository));
}

class MyApp extends StatelessWidget {
  final UserRepository repository;

  const MyApp({super.key, required this.repository});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: BlocProvider(
        create: (_) => UserBloc(repository: repository),
        child: UserScreen(),
      ),
    );
  }
}
