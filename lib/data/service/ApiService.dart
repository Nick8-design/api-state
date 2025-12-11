import 'package:dio/dio.dart';

import '../model/UserModel.dart';

class UserService{
  final Dio _dio = Dio();
  
  Future<List<UserModel>> fetchUsers() async{
    final res = await _dio.get("https://jsonplaceholder.typicode.com/users");
    return (res.data as List)
        .map((e)=>UserModel.fromJson(e))
        .toList();
  }
}