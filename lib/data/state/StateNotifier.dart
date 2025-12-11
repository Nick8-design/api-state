import 'package:api_learn/data/model/UserModel.dart';
import 'package:api_learn/data/service/ApiService.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class UserNotifier extends StateNotifier<List<UserModel>>{

  UserNotifier(this.service):super([]){
    loadUsers();
  }

  final UserService service;

  List<UserModel> _allUsers = [];

  void loadUsers() async{
    _allUsers=await service.fetchUsers();
    state=_allUsers;
  }


  void search(String query){
    if(query.isEmpty){
      state=_allUsers;
    }else{
      state=_allUsers
          .where((user)=>
      user.name.toLowerCase().contains(query.toLowerCase()) ||
          user.email.toLowerCase().contains(query.toLowerCase())).toList();
      
    }
  }




}