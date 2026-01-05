import 'package:expenso_part4_422/ui/Screen/Add_expense/bloc/expence_bloc.dart';
import 'package:expenso_part4_422/ui/Screen/on_bording/bloc/user_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:path/path.dart';

import 'data/Local/helper/db_helper.dart';
import 'domain/Constants/app_routes.dart';

void main() {
  runApp(
    MultiBlocProvider(
        providers:[
          BlocProvider(
              create: (context) => UserBloc(dbHelper: DBHelper.getInstance())
          ),
          BlocProvider(
              create: (context) => ExpenseBloc(dbHelper: DBHelper.getInstance())
          ),
        ],
        child: MyApp()
    )
      );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
        initialRoute: AppRoutes.splash,
        routes: AppRoutes.mRoutes(),

    );
  }
}


