import 'package:expenso_part4_422/ui/Screen/on_bording/bloc/user_event.dart';
import 'package:expenso_part4_422/ui/Screen/on_bording/bloc/user_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';


import '../../../../data/Local/helper/db_helper.dart';

class UserBloc extends Bloc<UserEvent,UserState>{
  DBHelper dbHelper;
  UserBloc({required this.dbHelper}) : super(UserInitialState()){

    on<RegisterUserEvent>((event, emit) async {

      emit(UserLoadingState());

      int check = await dbHelper.createUser(newUser: event.mUser);

      if(check==3){
        emit(UserSuccessState());
      } else if(check==2){
        emit(UserFailureState(errorMsg: "User already exists"));
      } else {
        emit(UserFailureState(errorMsg: "Somthing went wrong"));
      }
    });

    on<LoginUserEvent>((event, emit) async {
      emit(UserLoadingState());

      int check = await dbHelper.authenticateUser(email:event.email, pass: event.pass);

      if(check==1){
        emit(UserSuccessState());
      } else if(check==3){
        emit(UserFailureState(errorMsg: "Password increcte!!"));
      } else {
        emit(UserFailureState(errorMsg: "Email invalid!!"));
      }

    });

  }

}