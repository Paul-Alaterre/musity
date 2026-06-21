import 'package:flutter/material.dart';
import 'package:musity/services/userService.dart';
import 'package:musity/services/authService.dart';
import 'package:musity/models/userModel.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});
  AuthService _authService = AuthService();
  UserService userService = UserService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          child: Center(
            child: Column(
              children : [
                FutureBuilder<UserModel?>(
                  future: userService.getUser(_authService.currentUser!.uid),
                  builder: (context, snapshot) {
                    final user = snapshot.data;
                    return Text(user!.pseudo);
                  },
                ),
              ]
            ),
          )
        )
      )
    );
  }
}