import 'package:flutter/material.dart';
import 'package:user_gridview/data/models/user_model.dart';

class UserCard extends StatelessWidget {
  final UserModel user;

  const UserCard({super.key, required this.user});
  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.all(Radius.circular(12)),
      ),
      child: Column(children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(48),
          child: Image.asset(
            'image/${user.imageUrl}',
            width: 100,
            height: 100,
            fit: BoxFit.contain,
          ),
        ),
        Text(
          user.name,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
          textAlign: TextAlign.center,
        ),
        Text(
          user.job,
          style: TextStyle(color: Colors.grey[600]),
        )
      ]),
    );
  }
}
