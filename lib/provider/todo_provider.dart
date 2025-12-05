import 'package:flutter/material.dart';

import '../api_helper/todo_api_helper.dart';

class UserProvider extends ChangeNotifier
{
  List? Data = [];

  Future<List?> fetchUsers()async{
    ApiHelper apiHelper  = ApiHelper();
    Data = await apiHelper.fetchApiData();
    print("user print ho gaya  ${Data}");
    notifyListeners();
  }
}