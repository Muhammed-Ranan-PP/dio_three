import 'package:dio_three/api_bloc.dart';
import 'package:dio_three/api_event.dart';
import 'package:dio_three/api_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ApiScreen extends StatefulWidget {
  const ApiScreen({super.key});

  @override
  State<ApiScreen> createState() => _ApiScreenState();
}

class _ApiScreenState extends State<ApiScreen> {
  @override
  void initState(){
    super.initState();
    context.read<ApiBloc>().add(FetchApi());
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Dio"),
      ),
      body: BlocBuilder<ApiBloc,ApiState>(builder: (context,state){
         if(state is ApiLoading){
          return Center(
            child: CircularProgressIndicator(),
          );
         }
         if(state is ApiLoaded){
          return ListView.builder(
            itemCount: state.paths.length,
            itemBuilder: (context,index){
            final path = state.paths[index];
            return ListTile(
              title: Text(path.title),
              subtitle: Text(path.body),
            );
          }
          );
         }
         if(state is ApiError){
          return Center(
            child: Text(state.message),
          );
         }
         return Center(
          child: Text("No Post Availabale"),
         );
      }
      ),
    );
  }
}