import 'dart:developer';

import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:my_notes_app/Methods/my_custom_alert_dialog.dart';
import 'package:my_notes_app/Widgets/my_custom_container.dart';
import 'package:my_notes_app/Widgets/my_custom_text.dart';
import 'package:my_notes_app/Widgets/my_custom_text_field.dart';

class MyCustomAddNoteBottomSheet extends StatefulWidget {
  const MyCustomAddNoteBottomSheet({
    super.key,
    required this.myNotes,
    required this.myCategoryID,
    required this.myNotesCategoryName,
  });
  final CollectionReference myNotes;
  final String myCategoryID;
  final String myNotesCategoryName;

  @override
  State<MyCustomAddNoteBottomSheet> createState() =>
      _MyCustomAddNoteBottomSheetState();
}

class _MyCustomAddNoteBottomSheetState
    extends State<MyCustomAddNoteBottomSheet> {
  String? myNoteTitLe;
  String? myNoteContent;
  @override
  Widget build(BuildContext context) {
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
                physics: const BouncingScrollPhysics(),
                children: [
                  Padding(
                    padding: const EdgeInsets.only(
                      top: 32,
                    ),
                    child: MyCustomTextFieLd(
                      hintText: "Enter Your Note TitLe",
                      obscureText: false,
                      onChanged: (vaLue) {
                        setState(() {
                          myNoteTitLe = vaLue;
                        });
                      },
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  MyCustomTextFieLd(
                    maxLines: 5,
                    hintText: "Enter Your Note Content",
                    obscureText: false,
                    onChanged: (vaLue) {
                      setState(() {
                        myNoteContent = vaLue;
                      });
                    },
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  MyCustomContainer(
                    onTap: () async {
                      if ((myNoteTitLe != null &&
                              myNoteTitLe!.trim().isNotEmpty) &&
                          (myNoteContent != null &&
                              myNoteContent!.trim().isNotEmpty)) {
                        try {
                          await widget.myNotes.add({
                            "MyNoteTitLe": myNoteTitLe!.trim(),
                            "MyNoteContent": myNoteContent!.trim(),
                            "ID": FirebaseAuth.instance.currentUser!.uid,
                            "CreatedAt": FieldValue.serverTimestamp(),
                          });
                          if (!context.mounted) return;

                          Navigator.pop(context);
                        } catch (error) {
                          log(
                            "FaiLed To Add The Note: $error",
                          );

                          myCustomALertDiaLogMethod(
                            context,
                            text:
                                "FaiLed To Add The Note, PLease Try Again Later.",
                            titLe: "Error",
                            type: DialogType.error,
                          );
                        }
                      } else {
                        myCustomALertDiaLogMethod(
                          context,
                          text:
                              "PLease Enter The Note TitLe & The Note Content First.",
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
