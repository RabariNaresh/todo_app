import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';
import 'package:todo_app/provider/todo_provider.dart';



class TodoListpage extends StatefulWidget {
  const TodoListpage({super.key});

  @override
  State<TodoListpage> createState() => _TodoListpageState();
}

class _TodoListpageState extends State<TodoListpage> {
  @override
  Future<List> initState() async {
    // TODO: implement initState
    super.initState();
    final response = await http.get(Uri.parse('https://dummyjson.com/todos'));
    print("data print ho gaya   ${response.body.toString()}");
    if(response.statusCode==200)
    {
      List data = jsonDecode(response.body);
      print("data print ho gaya   ${data}");
      return data;
    }
    else
    {
      throw Exception('no data');
    }
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Todo List"),
        centerTitle: true,
      ),
      body: FutureBuilder(
          future: Provider.of<UserProvider>(context).fetchUsers(),
          builder: (context, snapshot) {
            final provider = Provider.of<UserProvider>(context);
            return ListView.builder(
              itemCount: provider.Data?.length,
              itemBuilder: (context, index) {
                final data = provider.Data?[index];
                print("dataprinthogaya  ${data}");
                return ListTile(
                  title: CircleAvatar(
                    radius: 35,
                    child: Text(data[index]['id'].toString()),
                  ),
                  subtitle: Text(data[index]['todo'],maxLines: 1,overflow: TextOverflow.ellipsis,),
                  leading: Text(data[index]['completed']),
                );
              },
            );
          },),
    );
  }
}
