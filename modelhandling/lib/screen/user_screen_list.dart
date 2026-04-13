import 'package:flutter/material.dart';
import 'package:modelhandling/controller/user_controller.dart';
import 'package:modelhandling/model/user_model.dart';

class UserScreenList extends StatefulWidget {
  const UserScreenList({super.key});

  @override
  State<UserScreenList> createState() => _UserScreenListState();
}

class _UserScreenListState extends State<UserScreenList> {
  final controller = UserController();

  List<User> users = [];
  final nameController = TextEditingController();
  final emailController = TextEditingController();

  //load users
  void loadUsers() async {
    final usersdata = await controller.getUsers();
    setState(() {
      users = usersdata;
    });
  }

  void addUser() async {
    if (nameController.text.isEmpty || emailController.text.isEmpty) return;

    final userdata = User(
      name: nameController.text,
      email: emailController.text,
    );
    await controller.addUser(userdata);
    nameController.clear();
    emailController.clear();
    loadUsers();
  }

  void deleteUser(int id) async {
    await controller.deleteUser(id);
    loadUsers();
  }

  @override
  void initState() {
    super.initState();
    loadUsers();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          //form
          TextField(
            controller: nameController,
            decoration: InputDecoration(labelText: 'Name'),
          ),
          TextField(
            controller: emailController,
            decoration: InputDecoration(labelText: 'Email'),
          ),
          ElevatedButton(
            onPressed: () {
              addUser();
            },
            child: Text('Add user'),
          ),

          //display user
          Expanded(
            child: ListView.builder(
              itemCount: users.length,
              itemBuilder: (context, index) {
                final listuser = users[index];
                return ListTile(
                  title: Text(listuser.name),
                  subtitle: Text(listuser.email),
                  trailing: IconButton(
                    icon: Icon(Icons.delete),
                    onPressed: () {
                      deleteUser(listuser.id!);
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
