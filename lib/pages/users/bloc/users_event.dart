abstract class UserEvent{}

class LoadUsersEvent extends UserEvent{}
class AddUserEvent extends UserEvent{
  final String name;
  final String email;

  AddUserEvent({required this.name, required this.email});
}
class DeleteUserEvent extends UserEvent{
  final int id;
  DeleteUserEvent({required this.id});
}