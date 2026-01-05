import 'package:flutter/cupertino.dart' show Placeholder, StatelessWidget, BuildContext, Widget;
import 'package:flutter/material.dart';

class NavProfilePage extends StatelessWidget {


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.purpleAccent.shade200,
      body: Center(
        child: Text("Profile"),
      ),
    );
  }
}
