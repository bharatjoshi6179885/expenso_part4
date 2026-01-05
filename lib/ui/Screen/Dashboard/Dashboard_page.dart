import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../domain/Constants/app_constants.dart';
import '../../../domain/Constants/app_routes.dart';
import 'new_pages/nav_noti_page.dart';
import 'new_pages/nav_profil_page.dart';
import 'new_pages/nav_state_page.dart';
import 'new_pages/new_home_page.dart';

class DashboardPage extends StatefulWidget {
  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int selectedIndex = 0;

  List<Widget> myPages = [
    NavHomePage(),
    NavStatePage(),
    NavHomePage(),
    NavNotiPage(),
    NavProfilePage()
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Dashbord"),
        actions: [
          IconButton(
              onPressed: () async {
                SharedPreferences prefs = await SharedPreferences.getInstance();
                //prefs.clear();
                prefs.setInt(AppConstants.pref_user_id, 0);

                Navigator.pushReplacementNamed(context, AppRoutes.login);
              },
              icon:Icon(Icons.logout)
          )
        ],
      ),
      body:myPages[selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        iconSize: 26,
        selectedItemColor: Colors.pinkAccent,
          unselectedItemColor: Colors.grey,
          onTap: (index){
          if(index==2){
            Navigator.pushNamed(context, AppRoutes.addExpense);
            
          }  else {
          selectedIndex = index;
          setState(() {

          });
          }

          },
          currentIndex: selectedIndex,
          items: [
        BottomNavigationBarItem(
            icon: Icon(Icons.home_sharp),
            label:"Home" ),
        BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart_outlined),
            label:"States"),
            BottomNavigationBarItem(
              icon: Container(
                padding: EdgeInsets.all(11),
                decoration:BoxDecoration(
                  color: Colors.pink.shade200,
                  borderRadius: BorderRadius.circular(11)
                ) ,

                child: Icon(Icons.add, color: Colors.white,),
              ),
                label:"Home" ),
        BottomNavigationBarItem(
            icon: Icon(Icons.notification_add_outlined),
            label:"Notification"),
        BottomNavigationBarItem(
            icon: Icon(Icons.account_circle_outlined),
            label:"Profile"),

      ]),
    );
  }
}
