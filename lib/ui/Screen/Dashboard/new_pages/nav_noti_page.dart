import 'package:flutter/cupertino.dart' show Placeholder, StatelessWidget, BuildContext, Widget;
import 'package:flutter/material.dart';

class NavNotiPage extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.amber.shade200,
      body: Center(
        child: Text("Notification"),
      ),
    );
  }
}