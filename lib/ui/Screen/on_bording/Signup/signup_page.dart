import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../data/Local/Model/user_model.dart';
import '../../../Custom_widgets/app_rounded_btn.dart';
import '../../../Custom_widgets/ui_helper.dart';
import '../bloc/user_bloc.dart';
import '../bloc/user_event.dart';
import '../bloc/user_state.dart';



class SignupPage extends StatelessWidget {
  var emailController = TextEditingController();
  var nameController = TextEditingController();
  var mobNoController = TextEditingController();
  var passCntroller = TextEditingController();
  var confirmPassController = TextEditingController();

  bool isPasswordVisible = false;
  bool isConfirmPasswordVisible = false;
  bool isCreatingAccount = false;

  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: SingleChildScrollView(
        child: Form(
        key: formKey,
        child: Padding(
          padding: const EdgeInsets.all(11.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Create accounte",style: TextStyle(fontSize: 34),),
              SizedBox(
                height: 21,
              ),
              TextFormField(
                validator: (value){
                  if(value==null  || value.isEmpty){
                    return "Plese enter your name";
                  }
                  return null;
                },
                controller: nameController,
                decoration: myFieldDecoration(
                    hint: "Enter your name here..",
                    label: "Name"
                ),
              ),
              SizedBox(
                height: 11,
              ),
              TextFormField(
                validator: (value){
                  final bool emailValid =
                  RegExp(r"^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$")
                  ///RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_'{|}~-]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
                       .hasMatch(value??"");

                  if(value==null  || value.isEmpty){
                    return "Plese enter your email";
                  } else if (!emailValid){
                    return "Plese enter a valid email";
                  } else {
                    return null;
                  }

                },
                controller: emailController,
                decoration: myFieldDecoration(
                    hint: "Enter your email here..",
                    label: "Email"
                ),
              ),
              SizedBox(
                height: 11,
              ),
              TextFormField(
                validator: (value){
                  if(value==null  || value.isEmpty){
                    return "Plese enter mobile no";
                  }
                  if(value.length!=10){
                    return "Plese enter valid mobile no";
                  }
                  return null;
                },
                keyboardType: TextInputType.number,
                controller: mobNoController,
                decoration: myFieldDecoration(
                    hint: "Enter your mobile no here..",
                    label: "Mobile No"
                ),
              ),
              SizedBox(
                height: 11,
              ),
              StatefulBuilder(
                  builder: (context, ss) {
                    return TextFormField(
                      validator: (value){
                        final bool passValid =
                        RegExp(r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$')
                            .hasMatch(value??"");

                        if(value==null  || value.isEmpty){
                          return "Plese enter your password";
                        } else if (!passValid){
                          return "Plese enter a valid password";
                        } else {
                          return null;
                        }
                      },
                      controller: passCntroller,
                      obscureText: !isPasswordVisible,
                      decoration: myFieldDecoration(
                          hint: "Enter your password here..",
                          label: "Password",
                          isPassword: true,
                          isPasswordVisible: isPasswordVisible,
                          onPasswordVisibilityTap: (){
                            isPasswordVisible = !isPasswordVisible;
                            ss((){});

                          }
                      ),
                    );
                  }
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text("Password must containat lest one uppercase letter, at least one lowercase letter, at least one digit, at least one special character (@\$!*?&), minimum 8 characters in length "),
              ),
              SizedBox(
                height: 11,
              ),
              StatefulBuilder(
                  builder: (context, ss) {
                    return TextFormField(
                      validator: (value){
                        if(value==null  || value.isEmpty){
                          return "Plese retype your password";
                        } else if(passCntroller.text!=value){
                          return "Password dose not match";
                        } else {
                          return null;
                        }
                      },
                      controller: confirmPassController,
                      obscureText: !isConfirmPasswordVisible,
                      decoration: myFieldDecoration(
                          hint: "Retype your password here..",
                          label: "Confirm Password",
                          isPassword: true,
                          isPasswordVisible: isConfirmPasswordVisible,
                          onPasswordVisibilityTap: (){
                            isConfirmPasswordVisible = !isConfirmPasswordVisible;
                            ss((){});

                          }
                      ),
                    );
                  }
              ),
              SizedBox(
                height: 21,
              ),



              BlocConsumer<UserBloc, UserState>(
                listener: (context, state) {
                  if(state is UserLoadingState){
                    isCreatingAccount = true;
                  }
                  if(state is UserFailureState){
                    isCreatingAccount = false;
                    ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content:Text(state.errorMsg),
                          backgroundColor: Colors.red,)
                    );
                  }
                  if(state is UserSuccessState){
                    isCreatingAccount = false;
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("Your account has been created successfully!!"),
                          backgroundColor: Colors.red,)
                    );
                  }

                },
                builder: (_, state){
                  return AppRoundedButton(
                    onTap: isCreatingAccount ? null : (){
                      if(formKey.currentState!.validate()){
                        ///create a user in DB
                        context.read<UserBloc>().add(
                            RegisterUserEvent(
                            mUser:UserModel(
                                name: nameController.text,
                                email: emailController.text,
                                mobNo: mobNoController.text,
                                pass: passCntroller.text
                            ) ));

                      }
                    },
                    title: isCreatingAccount ? "creating account..." : "SignUp",
                  );
                },

              ),




              SizedBox(
                height: 21,
              ),
              Center(
                child: InkWell(
                  onTap: (){
                    Navigator.pop(context);
                  },
                  child: RichText(
                    text: TextSpan(
                        children: [
                          TextSpan(
                            text: "Already have an account? ",
                            style: TextStyle(color: Colors.black),
                          ),
                          TextSpan(
                              text: "Login now..",
                              style: TextStyle(
                                  color: Colors.orange,
                                  fontWeight: FontWeight.bold
                              )
                          )
                        ]
                    ),

                  ),
                ),
              )

            ],
          ),
        ),
      ),))
    );
  }
}
