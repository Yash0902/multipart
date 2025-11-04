import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:multipart_project/bloc/upload_bloc.dart';
import 'package:multipart_project/core/constant/url.dart';
import 'package:multipart_project/data/network/apihandler.dart';
import 'package:multipart_project/data/repository/upload_repository.dart';
import 'package:multipart_project/presentation/upload_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => UploadBloc(UploadRepository())),
      ],
      child: MaterialApp(
        title: 'Flutter Demo',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        home: UploadScreen(),
      ),
    );
  }
}
