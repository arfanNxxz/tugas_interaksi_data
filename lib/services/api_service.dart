import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/todo.dart';

class ApiService {
  static const String url =
      'https://jsonplaceholder.typicode.com/todos';

  Future<List<Todo>> getTodos() async {
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      List jsonData = json.decode(response.body);

      return jsonData.map((e) => Todo.fromJson(e)).toList();
    } else {
      throw Exception('Gagal mengambil data');
    }
  }
}