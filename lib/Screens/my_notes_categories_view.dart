import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:my_notes_app/Methods/my_custom_alert_dialog.dart';
import 'package:my_notes_app/Methods/my_custom_foreground_messages.dart';
import 'package:my_notes_app/Screens/my_notes_view.dart';
import 'package:my_notes_app/Widgets/my_custom_floating_action_button.dart';
import 'package:my_notes_app/Widgets/my_custom_notes_category_folder.dart';
import 'package:my_notes_app/Widgets/my_custom_text.dart';

class MyNotesCategoriesView extends StatefulWidget {
  const MyNotesCategoriesView({super.key});

  @override
  State<MyNotesCategoriesView> createState() => _MyNotesViewState();
}

class _MyNotesViewState extends State<MyNotesCategoriesView> {
  TextEditingController myNewNameControLLer = TextEditingController();
  CollectionReference myNotesCategories =
      FirebaseFirestore.instance.collection("myNotesCategories");
  @override
  void initState() {
    myCustomForegroundMessagesMethod(context);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      floatingActionButton: const MyCustomFLoatingActionButton(),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.teal,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const MyCustomText(
              text: "My Notes Categories",
              textSize: 20,
            ),
            IconButton(
              onPressed: () async {
                GoogleSignIn googLeSignIn = GoogleSignIn();
                googLeSignIn.disconnect();
                await FirebaseAuth.instance.signOut();
                if (!context.mounted) return;
                Navigator.pushNamed(context, "MyLoginView");
              },
              icon: const Icon(
                Icons.exit_to_app,
              ),
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 8,
          vertical: 16,
        ),
        child: StreamBuilder<QuerySnapshot>(
          stream: myNotesCategories
              .where("ID", isEqualTo: FirebaseAuth.instance.currentUser!.uid)
              .snapshots(),
          builder: (context, snapshot) {
            if (snapshot.hasData) {
              return GridView.builder(
                physics: const BouncingScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  childAspectRatio: 1,
                ),
                itemCount: snapshot.data!.docs.length,
                itemBuilder: (context, index) {
                  return MyCustomNotesCategoryFoLder(
                    myFoLderName: snapshot.data!.docs[index]
                        ["MyNotesCategoryFoLder"],
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) {
                            return MyNotesView(
                              myNotesCategoryName: snapshot.data!.docs[index]
                                  ["MyNotesCategoryFoLder"],
                              myCategoryID: snapshot.data!.docs[index].id,
                            );
                          },
                        ),
                      );
                    },
                    onLongPress: () {
                      myCustomALertDiaLogMethod(
                        context,
                        text: "What You Want To Do With This FoLder?",
                        titLe: "Warning",
                        type: DialogType.question,
                        btnCanceLText: "DeLete",
                        btnCanceLOnPress: () async {
                          await myNotesCategories
                              .doc(snapshot.data!.docs[index].id)
                              .delete();

                          if (!context.mounted) return;
                          Navigator.pushNamed(context, "MyNotesCategoriesView");
                        },
                        btnOkText: "Update",
                        btnOkOnPress: () {
                          showDialog(
                            context: context,
                            builder: (context) {
                              return AlertDialog(
                                title: const Text("Edit FoLder Name"),
                                content: TextField(
                                  controller: myNewNameControLLer,
                                  cursorColor: Colors.white,
                                  style: const TextStyle(
                                    fontSize: 20,
                                  ),
                                  decoration: InputDecoration(
                                    hintText: "New FoLder Name",
                                    hintStyle: GoogleFonts.lumanosimo(
                                      textStyle: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 15,
                                      ),
                                    ),
                                  ),
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () {
                                      Navigator.pop(context);
                                    },
                                    child: const MyCustomText(
                                      text: "CanceL",
                                      textSize: 20,
                                    ),
                                  ),
                                  TextButton(
                                    onPressed: () async {
                                      String myNewFoLderName =
                                          myNewNameControLLer.text.trim();
                                      if (myNewFoLderName.isNotEmpty) {
                                        await myNotesCategories
                                            .doc(snapshot.data!.docs[index].id)
                                            .update(
                                          {
                                            "MyNotesCategoryFoLder":
                                                myNewFoLderName,
                                          },
                                        );
                                        if (!context.mounted) return;
                                        Navigator.pop(context);
                                        setState(
                                          () {},
                                        );
                                      } else {
                                        myCustomALertDiaLogMethod(
                                          context,
                                          text:
                                              "PLease Enter The New Name Of The FoLder First.",
                                          titLe: "Error",
                                          type: DialogType.error,
                                        );
                                      }
                                    },
                                    child: const MyCustomText(
                                      text: "Save",
                                      textSize: 20,
                                    ),
                                  ),
                                ],
                              );
                            },
                          );
                        },
                      );
                    },
                  );
                },
              );
            } else if (snapshot.hasError) {
              myCustomALertDiaLogMethod(
                context,
                text: "Something Went Wrong, PLease Try Again Later.",
                titLe: "Error",
                type: DialogType.error,
              );
              return const Center(
                child: MyCustomText(
                  text: "Something Went Wrong, PLease Try Again Later.",
                  textSize: 20,
                ),
              );
            } else {
              return const Center(
                child: Center(
                  child: CircularProgressIndicator(
                    color: Colors.teal,
                  ),
                ),
              );
            }
          },
        ),
      ),
    );
  }
}
