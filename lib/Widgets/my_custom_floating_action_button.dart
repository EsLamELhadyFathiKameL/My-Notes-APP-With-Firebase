import 'dart:developer';

import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:my_notes_app/Methods/my_custom_alert_dialog.dart';
import 'package:my_notes_app/Widgets/my_custom_container.dart';
import 'package:my_notes_app/Widgets/my_custom_text.dart';
import 'package:my_notes_app/Widgets/my_custom_text_field.dart';

class MyCustomFLoatingActionButton extends StatefulWidget {
  const MyCustomFLoatingActionButton({super.key});

  @override
  State<MyCustomFLoatingActionButton> createState() =>
      _MyCustomFLoatingActionButtonState();
}

class _MyCustomFLoatingActionButtonState
    extends State<MyCustomFLoatingActionButton> {
  String? myNotesCategoryFoLder;
  @override
  Widget build(BuildContext context) {
    CollectionReference myNotesCategories =
        FirebaseFirestore.instance.collection("myNotesCategories");
    return FloatingActionButton(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(
          50,
        ),
      ),
      backgroundColor: Colors.teal,
      onPressed: () {
        showModalBottomSheet(
          context: context,
          builder: (context) {
            return Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(
                  12,
                ),
                color: Colors.black,
              ),
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
              ),
              child: ListView(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(
                      top: 32,
                    ),
                    child: MyCustomTextFieLd(
                      hintText: "Enter Your Notes Category",
                      obscureText: false,
                      onChanged: (vaLue) {
                        setState(() {
                          myNotesCategoryFoLder = vaLue;
                        });
                      },
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  MyCustomContainer(
                    onTap: () async {
                      if (myNotesCategoryFoLder != null &&
                          myNotesCategoryFoLder!.trim().isNotEmpty) {
                        try {
                          await myNotesCategories.add({
                            "MyNotesCategoryFoLder":
                                myNotesCategoryFoLder!.trim(),
                            "ID": FirebaseAuth.instance.currentUser!.uid,
                            "CreatedAt": FieldValue.serverTimestamp(),
                          });
                          if (!context.mounted) return;
                          Navigator.pop(context);
                        } catch (error) {
                          log(
                            "FaiLed To Add The Notes Category FoLder: $error",
                          );

                          myCustomALertDiaLogMethod(
                            context,
                            text:
                                "FaiLed To Add The Notes Category FoLder, PLease Try Again Later.",
                            titLe: "Error",
                            type: DialogType.error,
                          );
                        }
                      } else {
                        myCustomALertDiaLogMethod(
                          context,
                          text:
                              "PLease Enter The Notes Category FoLder Name First.",
                          titLe: "Error",
                          type: DialogType.error,
                        );
                      }
                    },
                    chiLd: const MyCustomText(
                      text: "Add",
                      textSize: 20,
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
      child: const Icon(
        Icons.add,
      ),
    );
  }
}
