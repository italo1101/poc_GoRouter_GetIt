import 'package:flutter_api_demo/entities/user.dart';

abstract class UserState{}

class UserInitialState extends UserState{}
class UserLoadingState extends UserState{}
class UserLoadedState extends UserState{
  final List<User> users;
  UserLoadedState(this.users);
}
class UserErrorState extends UserState{
  final String message;
  UserErrorState(this.message);
}
class UserAddedState extends UserState{}

