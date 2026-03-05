import 'package:flutter/material.dart';
import 'package:user_gridview/logic/cubits/user_grid/user_grid.state.dart';
import 'package:user_gridview/logic/cubits/user_grid/user_grid_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UserGridScreen extends StatefulWidget {
  const UserGridScreen({super.key});

  @override
  State<UserGridScreen> createState() => _UserGridScreenState();
}

class _UserGridScreenState extends State<UserGridScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Users'),
      ),
      body: BlocBuilder<UserGridCubit, UserState>(builder: (context, state) {
        if (state is UserGridLoading) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        } else if (state is UserGridLoaded) {
        } else if (state is UserGridError) {
          return Center(
            child: Text(state.message),
          );
        }
        return const Center(
          child: Text('Veri yüklemek için buttona basın'),
        );
      }),
    );
  }
}
