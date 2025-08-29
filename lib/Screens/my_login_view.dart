// ignore_for_file: unused_local_variable

import 'dart:developer';

import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:my_notes_app/Methods/my_custom_alert_dialog.dart';
import 'package:my_notes_app/Methods/my_custom_google_login.dart';
import 'package:my_notes_app/Widgets/my_custom_container.dart';
import 'package:my_notes_app/Widgets/my_custom_text.dart';
import 'package:my_notes_app/Widgets/my_custom_text_field.dart';

class MyLoginView extends StatefulWidget {
  const MyLoginView({super.key});

  @override
  State<MyLoginView> createState() => _MyLoginViewState();
}

class _MyLoginViewState extends State<MyLoginView> {
  final formKey = GlobalKey<FormState>();
  String? loginEmaiL;
  String? loginPassword;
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
                        text: "Login",
                        textSize: 20,
                      ),
                      const SizedBox(
                        height: 5,
                      ),
                      const MyCustomText(
                        text: "Login To Continue Using The APP",
                        textSize: 15,
                      ),
                      const SizedBox(
                        height: 20,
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
                          loginEmaiL = vaLue;
                        },
                        obscureText: false,
                        hintText: "Enter Your EmaiL",
                      ),
                      const SizedBox(
                        height: 20,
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
                          loginPassword = vaLue;
                        },
                        obscureText: true,
                        hintText: "Enter Your Password",
                      ),
                      const SizedBox(
                        height: 5,
                      ),
                      GestureDetector(
                        onTap: () async {
                          if (loginEmaiL?.isEmpty ?? true) {
                            myCustomALertDiaLogMethod(
                              context,
                              text:
                                  "PLease Enter Your EmaiL First To Reset Your Password.",
                              titLe: "Error",
                              type: DialogType.error,
                            );
                            return;
                          }
                          try {
                            await FirebaseAuth.instance
                                .sendPasswordResetEmail(email: loginEmaiL!);
                            if (!context.mounted) return;
                            myCustomALertDiaLogMethod(
                              context,
                              text:
                                  "PLease Check Your EmaiL To Reset Your Password.",
                              titLe: "Password Reset",
                              type: DialogType.success,
                            );
                          } on Exception catch (e) {
                            log(
                              e.toString(),
                            );
                            myCustomALertDiaLogMethod(
                              context,
                              text: "The User Not Found.",
                              titLe: "Error",
                              type: DialogType.error,
                            );
                          }
                        },
                        child: Container(
                          alignment: Alignment.centerRight,
                          child: const MyCustomText(
                            text: "Forgot Password?",
                            textSize: 15,
                            textCoLor: Colors.teal,
                          ),
                        ),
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
                              await myCustomLoginMethod();
                              if (!context.mounted) return;
                              myCustomALertDiaLogMethod(
                                context,
                                text: "SuccessfuLLy Login.",
                                titLe: "Success",
                                type: DialogType.success,
                                btnOkOnPress: () {
                                  Navigator.pushNamed(
                                    context,
                                    "MyNotesCategoriesView",
                                  );
                                },
                              );
                            } on FirebaseAuthException catch (e) {
                              if (e.code == "user-not-found") {
                                myCustomALertDiaLogMethod(
                                  context,
                                  text: "No User Found For That EmaiL.",
                                  titLe: "Error",
                                  type: DialogType.error,
                                );
                              } else if (e.code == "wrong-password") {
                                myCustomALertDiaLogMethod(
                                  context,
                                  text:
                                      "Wrong Password Provided For That User.",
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
                          text: "Login",
                          textSize: 20,
                        ),
                      ),
                      const SizedBox(
                        height: 15,
                      ),
                      MyCustomContainer(
                        onTap: () {
                          myCustomSignInWithGoogLeMethod(context);
                        },
                        chiLd: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const MyCustomText(
                              text: "Login With GoogLe",
                              textSize: 20,
                            ),
                            const SizedBox(
                              width: 10,
                            ),
                            Image.asset(
                              "Images/GoogLe Logo.jpg",
                              height: 40,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(
                        height: 15,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const MyCustomText(
                            text: "Don't Have An Account?",
                            textSize: 15,
                          ),
                          const SizedBox(
                            width: 5,
                          ),
                          GestureDetector(
                            onTap: () {
                              Navigator.pushNamed(context, "MyRegisterView");
                            },
                            child: const MyCustomText(
                              text: "Register",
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

  Future<void> myCustomLoginMethod() async {
    UserCredential userLogin =
        await FirebaseAuth.instance.signInWithEmailAndPassword(
      email: loginEmaiL!,
      password: loginPassword!,
    );
  }
}
