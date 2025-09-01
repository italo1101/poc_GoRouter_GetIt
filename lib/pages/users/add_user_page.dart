import 'package:flutter/material.dart';
import 'package:flutter_api_demo/pages/users/bloc/users_bloc.dart';
import 'package:flutter_api_demo/pages/users/bloc/users_event.dart';
import 'package:flutter_api_demo/pages/users/bloc/users_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class AddUserPage extends StatefulWidget {
  const AddUserPage({Key? key}) : super(key: key);

  @override
  State<AddUserPage> createState() => _AddUserPageState();
}

class _AddUserPageState extends State<AddUserPage> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();

  @override
  void initState() {
    super.initState();
  }

  salvar() {
    if (_formKey.currentState!.validate()) {
      BlocProvider.of<UsersBloc>(context).add(
        AddUserEvent(name: _name.text, email: _email.text),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Adicionar Usuário'),
      ),
      body: BlocListener<UsersBloc, UserState>(
        listener: (context, state) {
          if (state is UserAddedState) {
            GoRouter.of(context).pop();
          }
        },
        child: BlocBuilder<UsersBloc, UserState>(
          builder: (context, state) {
            final isLoading = state is UserLoadingState;

            return Form(
              key: _formKey,
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    TextFormField(
                      controller: _name,
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(),
                        labelText: 'Nome',
                      ),
                      validator: (value) {
                        if (value!.isEmpty) {
                          return 'Informe o nome do usuário!';
                        }

                        return null;
                      },
                    ),
                    const SizedBox(height: 24),
                    TextFormField(
                      controller: _email,
                      keyboardType: TextInputType.emailAddress,
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(),
                        labelText: 'Email',
                      ),
                      validator: (value) {
                        if (value!.isEmpty) {
                          return 'Informe o email do usuário!';
                        }

                        return null;
                      },
                    ),
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: isLoading ? null : salvar,
                        child: isLoading
                            ? const CircularProgressIndicator()
                            : const Text('Salvar'),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
