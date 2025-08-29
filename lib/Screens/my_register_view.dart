// ignore_for_file: unused_local_variable

import 'dart:developer';

import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:my_notes_app/Methods/my_custom_alert_dialog.dart';
import 'package:my_notes_app/Widgets/my_custom_container.dart';
import 'package:my_notes_app/Widgets/my_custom_text.dart';
import 'package:my_notes_app/Widgets/my_custom_text_field.dart';

class MyRegisterView extends StatefulWidget {
  const MyRegisterView({super.key});

  @override
  State<MyRegisterView> createState() => _MyRegisterViewState();
}

class _MyRegisterViewState extends State<MyRegisterView> {
  final formKey = GlobalKey<FormState>();
  String? registrationEmaiL;
  String? registrationPassword;
  String? userName;
  bool inAsyncCall = false;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ModalProgressHUD(
        inAsyncCall: inAsyncCall,
        child: Scaffold(
          body: Center(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 8,
                ),
                child: Form(
                  key: formKey,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Container(
                          height: 80,
                          width: 80,
                          decoration: BoxDecoration(
                            color: Colors.grey,
                            borderRadius: BorderRadius.circular(50),
                          ),
                          alignment: Alignment.center,
                          child: Image.asset(
                            "Images/Logo.png",
                            height: 100,
                            width: 60,
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      const MyCustomText(
                        text: "Sign Up",
                        textSize: 20,
                      ),
                      const SizedBox(
                        height: 5,
                      ),
                      const MyCustomText(
                        text: "Sign Up To Continue Using The APP",
                        textSize: 15,
                      ),
                      const SizedBox(
                        height: 15,
                      ),
                      const MyCustomText(
                        text: "User Name",
                        textSize: 20,
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      MyCustomTextFieLd(
                        onChanged: (vaLue) {
                          userName = vaLue;
                        },
                        obscureText: false,
                        hintText: "Enter Your User Name",
                      ),
                      const SizedBox(
                        height: 15,
                      ),
                      const MyCustomText(
                        text: "EmaiL",
                        textSize: 20,
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      MyCustomTextFieLd(
                        onChanged: (vaLue) {
                          registrationEmaiL = vaLue;
                        },
                        obscureText: false,
                        hintText: "Enter Your EmaiL",
                      ),
                      const SizedBox(
                        height: 15,
                      ),
                      const MyCustomText(
                        text: "Password",
                        textSize: 20,
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      MyCustomTextFieLd(
                        maxLines: 1,
                        onChanged: (vaLue) {
                          registrationPassword = vaLue;
                        },
                        obscureText: true,
                        hintText: "Enter Your Password",
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      MyCustomContainer(
                        onTap: () async {
                          if (formKey.currentState!.validate()) {
                            setState(() {
                              inAsyncCall = true;
                            });
                            try {
                              await myCustomRegistrationMethod();
                              if (!context.mounted) return;
                              myCustomALertDiaLogMethod(
                                context,
                                text: "SuccessfuLLy Registration.",
                                titLe: "Success",
                                type: DialogType.success,
                                btnOkOnPress: () {
                                  Navigator.pushNamed(
                                    context,
                                    "MyLoginView",
                                  );
                                },
                              );
                            } on FirebaseAuthException catch (e) {
                              if (e.code == "weak-password") {
                                myCustomALertDiaLogMethod(
                                  context,
                                  text: "The Password Provided Is Too Weak.",
                                  titLe: "Error",
                                  type: DialogType.error,
                                );
                              } else if (e.code == "email-already-in-use") {
                                myCustomALertDiaLogMethod(
                                  context,
                                  text:
                                      "The Account ALready Exists For That EmaiL.",
                                  titLe: "Error",
                                  type: DialogType.error,
                                );
                              }
                            } catch (e) {
                              log(
                                e.toString(),
                              );
                              myCustomALertDiaLogMethod(
                                context,
                                text: "An Error Occurred, PLease Try Again.",
                                titLe: "Error",
                                type: DialogType.error,
                              );
                            } finally {
                              setState(() {
                                inAsyncCall = false;
                              });
                            }
                          }
                        },
                        chiLd: const MyCustomText(
                          text: "Sign Up",
                          textSize: 20,
                        ),
                      ),
                      const SizedBox(
                        height: 15,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const MyCustomText(
                            text: "ALready Have An Account?",
                            textSize: 15,
                          ),
                          const SizedBox(
                            width: 5,
                          ),
                          GestureDetector(
                            onTap: () {
                              Navigator.pop(context);
                            },
                            child: const MyCustomText(
                              text: "Login",
                              textSize: 15,
                              textCoLor: Colors.teal,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> myCustomRegistrationMethod() async {
    UserCredential userRegistration =
        await FirebaseAuth.instance.createUserWithEmailAndPassword(
      email: registrationEmaiL!,
      password: registrationPassword!,
    );
  }
}
