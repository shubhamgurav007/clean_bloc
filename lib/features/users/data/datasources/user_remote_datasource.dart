// data/datasources/user_remote_datasource.dart

import 'package:dio/dio.dart';
import '../models/user_model.dart';

abstract class UserRemoteDataSource {
  Future<List<UserModel>> getUsers();
}

class UserRemoteDataSourceImpl implements UserRemoteDataSource {
  final Dio dio;

  UserRemoteDataSourceImpl(this.dio);

  @override
  Future<List<UserModel>> getUsers() async {
    final response = await dio.get(
      'https://jsonplaceholder.typicode.com/users',
    );

    return (response.data as List)
        .map((json) => UserModel.fromJson(json))
        .toList();
  }
}
