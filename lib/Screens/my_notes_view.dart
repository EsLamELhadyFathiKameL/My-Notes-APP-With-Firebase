import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_notes_app/Methods/my_custom_alert_dialog.dart';
import 'package:my_notes_app/Widgets/my_custom_add_note_bottom_sheet.dart';
import 'package:my_notes_app/Widgets/my_custom_note.dart';
import 'package:my_notes_app/Widgets/my_custom_text.dart';

class MyNotesView extends StatefulWidget {
  const MyNotesView({
    super.key,
    required this.myCategoryID,
    required this.myNotesCategoryName,
  });
  final String myCategoryID;
  final String myNotesCategoryName;

  @override
  State<MyNotesView> createState() => _MyNotesViewState();
}

class _MyNotesViewState extends State<MyNotesView> {
  TextEditingController myNewNoteTitLeControLLer = TextEditingController();
  TextEditingController myNewNoteContentControLLer = TextEditingController();

  late CollectionReference myNotes;

  @override
  void initState() {
    super.initState();
    myNotes = FirebaseFirestore.instance
        .collection("myNotesCategories")
        .doc(widget.myCategoryID)
        .collection("myNotes");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      floatingActionButton: MyCustomAddNoteBottomSheet(
        myNotes: myNotes,
        myCategoryID: widget.myCategoryID,
        myNotesCategoryName: widget.myNotesCategoryName,
      ),
      appBar: AppBar(
        backgroundColor: Colors.teal,
        leading: IconButton(
          onPressed: () {
            Navigator.pushNamed(context, "MyNotesCategoriesView");
          },
          icon: const Icon(
            Icons.arrow_back,
            color: Colors.white,
          ),
        ),
        title: MyCustomText(
          text: "My ${widget.myNotesCategoryName} Notes",
          textSize: 20,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 8,
          vertical: 16,
        ),
        child: StreamBuilder<QuerySnapshot>(
          stream: myNotes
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
                  return MyCustomNote(
                    myNoteTitLe: snapshot.data!.docs[index]["MyNoteTitLe"],
                    myNoteContent: snapshot.data!.docs[index]["MyNoteContent"],
                    onLongPress: () {
                      myCustomALertDiaLogMethod(
                        context,
                        text: "What You Want To Do With This Note?",
                        titLe: "Warning",
                        type: DialogType.question,
                        btnCanceLText: "DeLete",
                        btnCanceLOnPress: () async {
                          await myNotes
                              .doc(snapshot.data!.docs[index].id)
                              .delete();

                          if (!context.mounted) return;
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) {
                                return MyNotesView(
                                  myCategoryID: widget.myCategoryID,
                                  myNotesCategoryName:
                                      widget.myNotesCategoryName,
                                );
                              },
                            ),
                          );
                        },
                        btnOkText: "Update",
                        btnOkOnPress: () {
                          showDialog(
                            context: context,
                            builder: (context) {
                              return AlertDialog(
                                title: const Text("Edit The Note"),
                                content: Column(
                                  children: [
                                    TextField(
                                      controller: myNewNoteTitLeControLLer,
                                      cursorColor: Colors.white,
                                      style: const TextStyle(
                                        fontSize: 20,
                                      ),
                                      decoration: InputDecoration(
                                        hintText: "New Note TitLe",
                                        hintStyle: GoogleFonts.lumanosimo(
                                          textStyle: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 15,
                                          ),
                                        ),
                                      ),
                                    ),
                                    TextField(
                                      controller: myNewNoteContentControLLer,
                                      cursorColor: Colors.white,
                                      style: const TextStyle(
                                        fontSize: 20,
                                      ),
                                      decoration: InputDecoration(
                                        hintText: "New Note Content",
                                        hintStyle: GoogleFonts.lumanosimo(
                                          textStyle: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 15,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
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
                                      String myNewNoteTitLe =
                                          myNewNoteTitLeControLLer.text.trim();
                                      String myNewNoteContent =
                                          myNewNoteContentControLLer.text
                                              .trim();
                                      if (myNewNoteTitLe.isNotEmpty &&
                                          myNewNoteContent.isNotEmpty) {
                                        await myNotes
                                            .doc(snapshot.data!.docs[index].id)
                                            .update(
                                          {
                                            "MyNoteTitLe": myNewNoteTitLe,
                                            "MyNoteContent": myNewNoteContent,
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
                                              "PLease Enter The New TitLe & The New Content Of The Note First.",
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
