import 'package:flutter/material.dart';
import 'package:flutter_api_demo/entities/user.dart';
import 'package:flutter_api_demo/repositories/users_repository.dart';

enum Status { loading, updating, success, error }

class UsersController {
  final users = ValueNotifier<List<User>>([]);
  UsersRepository usersRepository;
  final status = ValueNotifier(Status.loading);
  int currentUserIndex = -1;

  String avatarDefault = 'https://cdn1.iconfinder.com/data/icons/user-pictures/100/male3-64.png';

  UsersController({required this.usersRepository}) {
    loadUsers();
  }

  loadUsers() async {
    status.value = Status.loading;
    users.value = await usersRepository.getAll();
    status.value = Status.success;
  }

  removeUser(int userIndex) async {
    currentUserIndex = userIndex;
    status.value = Status.updating;

    await usersRepository.delete(users.value[userIndex]);
    users.value = usersRepository.users;

    currentUserIndex = -1;
    status.value = Status.success;
  }

  addUser(String name, String email) async {
    status.value = Status.updating;
    await usersRepository.store(name, email);
    users.value = usersRepository.users;
    status.value = Status.success;
  }
}
