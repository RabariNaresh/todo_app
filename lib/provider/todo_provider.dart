import 'package:flutter/material.dart';

import '../api_helper/todo_api_helper.dart';

class UserProvider extends ChangeNotifier
{
  List? users = [];

  Future<List?> fetchUsers()async{
    ApiHelper apiHelper  = ApiHelper();
    users = await apiHelper.fetchApiData();
    print("user print ho gaya  ${users}");
    notifyListeners();
  }
}