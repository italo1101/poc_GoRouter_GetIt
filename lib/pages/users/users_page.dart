import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_api_demo/pages/users/bloc/users_bloc.dart';
import 'package:flutter_api_demo/pages/users/bloc/users_event.dart';
import 'package:flutter_api_demo/pages/users/bloc/users_state.dart';
import 'package:flutter_api_demo/services/auth_service.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_api_demo/providers.dart';

class UsersPage extends StatefulWidget {
  const UsersPage({Key? key}) : super(key: key);

  @override
  State<UsersPage> createState() => _UsersPageState();
}

class _UsersPageState extends State<UsersPage> {
  @override
  void initState() {
    super.initState();
    BlocProvider.of<UsersBloc>(context).add(LoadUsersEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Usuarios'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => BlocProvider.of<UsersBloc>(context).add(LoadUsersEvent()),
          ),
          IconButton(
            onPressed: () => context.push('/users/add'),
            icon: const Icon(Icons.person_add),
          ),
          IconButton(
            onPressed: () => getIt<AuthService>().logout(),
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: BlocConsumer<UsersBloc, UserState>(
        listener: (context, state){
          if (state is UserAddedState){
            BlocProvider.of<UsersBloc>(context).add(LoadUsersEvent());
          }else if(state is UserErrorState){
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
          }
        },
        builder: (context, state) {
          if (state is UserLoadingState) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          } else if (state is UserLoadedState) {
            return ListView.separated(
              itemCount: state.users.length,
              itemBuilder: (context, int index) {
                final user = state.users[index];
                return ListTile(
                  onTap: () => context.push('/users/${user.id}'),
                  leading: CircleAvatar(
                    child: ClipRRect(
                      borderRadius: const BorderRadius.all(Radius.circular(50)),
                      child: Image(
                        image: CachedNetworkImageProvider(
                          user.avatar ?? 'https://i.stack.imgur.com/l60Hf.png',
                        ),
                      ),
                    ),
                  ),
                  title: Text(user.name),
                  subtitle: Text(user.email),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete),
                    iconSize: 28,
                    color: Colors.red,
                    tooltip: 'Excluir usuário',
                    onPressed: () {
                      final userId = int.tryParse(user.id ?? '0') ?? 0;
                      BlocProvider.of<UsersBloc>(context).add(DeleteUserEvent(id: userId));
                    },
                  ),
                );
              },
              separatorBuilder: (_, __) => const Divider(),
            );
          } else if (state is UserErrorState) {

            return Center(child: Text(state.message));
          }

          return const SizedBox();
        },
      ),
    );
  }
}