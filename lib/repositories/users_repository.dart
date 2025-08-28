import 'dart:convert';

import 'package:flutter_api_demo/configs.dart';
import 'package:flutter_api_demo/entities/user.dart';
import 'package:flutter_api_demo/transformers/user_transformer.dart';
import 'package:http/http.dart' as http;

class UsersRepository {
  List<User> users = [];

  UsersRepository();

  Future<List<User>> getAll() async {
    final url = Uri.parse('$BASE_API/usuarios/users');
    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        users.clear();
        final usersList = jsonDecode(response.body) as List;
        for (var user in usersList) {
          users.add(UserTransformer.fromMap(user));
        }
      }
    } catch (e) {
      print('erro ao buscar usuários: $e');
    }

    return users;
  }

  Future<void> store(String name, String email) async {
    final url = Uri.parse('$BASE_API/usuarios/users');
    try {
      final response =
          await http.post(url, body: {'name': name, 'email': email});

      if (response.statusCode == 201) {
        final user = jsonDecode(response.body) as Map<String, dynamic>;
        users.add(UserTransformer.fromMap(user));
        await getAll();
      } else {
        print('Erro ao cadastrar usuario. Status ${response.statusCode}');
      }
    } catch (e) {
      print('Erro de rede ao cadastrar: $e');
    }
  }

  Future<void> delete(User user) async {
    final url = Uri.parse('$BASE_API/usuarios/users/${user.id}');
    try {
      final response = await http.delete(url);

      if (response.statusCode == 200) {
        await getAll();
      } else {
        print('Erro ao deletar usuário. Status: ${response.statusCode}');
      }
    } catch (e) {
      print('Erro de rede ao deletar: $e');
    }
  }
}
