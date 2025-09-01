import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_api_demo/entities/user.dart';
import 'package:flutter_api_demo/pages/users/bloc/users_bloc.dart';
import 'package:flutter_api_demo/pages/users/bloc/users_event.dart';
import 'package:flutter_api_demo/pages/users/bloc/users_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DetailUserPage extends StatefulWidget {
  final String userId;

  const DetailUserPage({
    Key? key,
    required this.userId,
  }) : super(key: key);

  @override
  State<DetailUserPage> createState() => _DetailUserPageState();
}

class _DetailUserPageState extends State<DetailUserPage> {
  @override
  void initState() {
    super.initState();
    BlocProvider.of<UsersBloc>(context).add(LoadUsersEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: BlocBuilder<UsersBloc, UserState>(
        builder: (context, state) {
          if (state is UserLoadingState) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          } else if (state is UserLoadedState) {
            final user = state.users.firstWhere(
                  (user) => user.id == widget.userId,
              orElse: () => User(id: null, name: 'Usuário não encontrado', email: '...', avatar: null),
            );

            if (user.id == null) {
              return const Center(child: Text('Erro: Usuário não encontrado.'));
            }

            return ListView(
              children: [
                Center(
                  child: ClipRRect(
                    borderRadius: const BorderRadius.all(Radius.circular(150)),
                    child: user.avatar != null
                        ? Image(
                      image: CachedNetworkImageProvider(user.avatar!),
                    )
                        : const Icon(
                      Icons.person,
                      size: 200,
                      color: Colors.grey,
                    ),
                  ),
                ),
                ListTile(
                  leading: const Icon(Icons.people),
                  title: Text(user.name),
                ),
                ListTile(
                  leading: const Icon(Icons.email),
                  title: Text(user.email),
                ),
              ],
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
