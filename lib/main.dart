import 'package:clean_bloc/features/users/data/datasources/user_remote_datasource.dart';
import 'package:clean_bloc/features/users/data/repositories/user_repository_impl.dart';
import 'package:clean_bloc/features/users/domain/usecases/get_users.dart';
import 'package:clean_bloc/features/users/presentation/bloc/user_bloc.dart';
import 'package:clean_bloc/features/users/presentation/pages/users_page.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  final dio = Dio();
  final remoteDataSource = UserRemoteDataSourceImpl(dio);
  final repository = UserRepositoryImpl(remoteDataSource);
  final getUsers = GetUsers(repository);

  runApp(BlocProvider(create: (_) => UserBloc(getUsers), child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: UsersPage(),
    );
  }
}
