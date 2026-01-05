import 'package:flutter/cupertino.dart';
import '../../ui/Screen/Add_expense/add_expences.dart';
import '../../ui/Screen/Dashboard/Dashboard_page.dart';
import '../../ui/Screen/Splash/spalsh_page.dart';
import '../../ui/Screen/on_bording/Login/login_page.dart' show LoginPage;
import '../../ui/Screen/on_bording/Signup/signup_page.dart' show SignupPage;


class AppRoutes{

  static const String splash = "/";
  static const String login = "/login";
  static const String signup = "/signup";
  static const String dashbourd = "/dashbourd";
  static const String addExpense = "/addExpense";
  static const String stats = "/stats";


  static Map<String, WidgetBuilder> mRoutes() => {
    splash : (_) => SpalshPage(),
    login : (_) => LoginPage(),
    signup : (_) => SignupPage(),
    dashbourd : (_) => DashboardPage(),
    addExpense : (_) => AddExpensePage()
  };

}