import 'package:api_learn/data/model/UserModel.dart';
import 'package:api_learn/data/service/ApiService.dart';
import 'package:api_learn/data/state/StateNotifier.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final userProvider = StateNotifierProvider<UserNotifier,List<UserModel>>((ref){
  return UserNotifier(UserService());
});

