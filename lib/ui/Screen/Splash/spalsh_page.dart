import 'dart:async';

//import 'package:expenso_422/Domain/Constants/app_constants.dart';
//import 'package:expenso_422/Domain/Constants/app_routes.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../domain/Constants/app_constants.dart';
import '../../../domain/Constants/app_routes.dart';

class SpalshPage extends StatefulWidget {
  const SpalshPage({super.key});

  @override
  State<SpalshPage> createState() => _SpalshPageState();
}

class _SpalshPageState extends State<SpalshPage> {

  @override
  void initState(){
    super.initState();

    Timer(
      Duration(seconds: 4),() async {
        SharedPreferences prefs = await SharedPreferences.getInstance();
        int userId = prefs.getInt(AppConstants.pref_user_id) ?? 0;
        String nextPage = AppRoutes.login;

        if(userId>0){
          nextPage = AppRoutes.dashbourd;
        }

        Navigator.pushReplacementNamed(context, nextPage);
    }
    );
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(""),
      ),
      body: SizedBox(
        width: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              AppConstants.img_3d_wallet,
              width: 200, height: 200,
            ),
            SizedBox(height: 11,),
            Text(
                'Expenso',
            style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold
            ),)
          ],
        ),
      ),
    );
  }
}
