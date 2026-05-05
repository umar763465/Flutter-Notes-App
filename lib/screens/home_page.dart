import 'package:flutter/material.dart';
import 'package:notes/database/local/note_model.dart';
import 'package:notes/database/local/notes_respository.dart';
import 'package:notes/screens/note_details_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  NotesRepository repo = NotesRepository();
  List<NoteModel> notes = [];

  //controllers
  TextEditingController titleController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();

  @override
  void initState() {
    super.initState();
    loadNotes();
  }

  void loadNotes() async {
    notes = await repo.getAllNotes();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Notes',
          style: TextStyle(color: Colors.white, fontSize: 20),
        ),
        centerTitle: true,
        backgroundColor: Colors.amber[500],
      ),
      body: Container(
        color: Colors.black87,
        width: double.infinity,
        height: double.infinity,
        child: notes.isEmpty
            ? const Center(
                child: Text(
                  'No notes yet!!',
                  style: TextStyle(color: Colors.white, fontSize: 20),
                ),
              )
            : ListView.builder(
                itemCount: notes.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    child: InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                NoteDetailsPage(note: notes[index]),
                          ),
                        );
                      },
                      child: Card(
                        color: Colors.grey[800],
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 4,
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              // NOTE NUMBER
                              CircleAvatar(
                                backgroundColor: Colors.amber,
                                child: Text(
                                  (index + 1).toString(),
                                  style: const TextStyle(color: Colors.black),
                                ),
                              ),

                              const SizedBox(width: 12),

                              // TITLE + DESCRIPTION AREA (EXPANDED = MORE SPACE)
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      notes[index].title,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        fontSize: 18,
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),

                                    const SizedBox(height: 6),

                                    Text(
                                      notes[index].description,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        color: Colors.white70,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              const SizedBox(width: 10),

                              // ACTION BUTTONS (RIGHT SIDE)
                              Column(
                                children: [
                                  IconButton(
                                    onPressed: () {
                                      titleController.text = notes[index].title;
                                      descriptionController.text =
                                          notes[index].description;

                                      showDialog(
                                        context: context,
                                        builder: (context) {
                                          return AlertDialog(
                                            backgroundColor: Colors.black,
                                            title: const Text(
                                              'Edit Note',
                                              style: TextStyle(
                                                color: Colors.white,
                                              ),
                                            ),
                                            content: Column(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                TextField(
                                                  controller: titleController,
                                                  style: const TextStyle(
                                                    color: Colors.white,
                                                  ),
                                                  decoration:
                                                      const InputDecoration(
                                                        labelText: "Title",
                                                        labelStyle: TextStyle(
                                                          color: Colors.white70,
                                                        ),
                                                      ),
                                                ),

                                                const SizedBox(height: 10),

                                                TextField(
                                                  controller:
                                                      descriptionController,
                                                  maxLines: 7,
                                                  style: const TextStyle(
                                                    color: Colors.white,
                                                  ),
                                                  decoration:
                                                      const InputDecoration(
                                                        labelText:
                                                            "Description",
                                                        labelStyle: TextStyle(
                                                          color: Colors.white70,
                                                        ),
                                                      ),
                                                ),

                                                const SizedBox(height: 10),

                                                Row(
                                                  children: [
                                                    Expanded(
                                                      child: ElevatedButton(
                                                        style:
                                                            ElevatedButton.styleFrom(
                                                              backgroundColor:
                                                                  Colors.amber,
                                                            ),
                                                        onPressed: () async {
                                                          await repo.updateNote(
                                                            NoteModel(
                                                              id: notes[index]
                                                                  .id,
                                                              title:
                                                                  titleController
                                                                      .text,
                                                              description:
                                                                  descriptionController
                                                                      .text,
                                                            ),
                                                          );

                                                          Navigator.pop(
                                                            context,
                                                          );
                                                          loadNotes();
                                                        },
                                                        child: const Text(
                                                          "Update",
                                                          style: TextStyle(
                                                            color: Colors.black,
                                                          ),
                                                        ),
                                                      ),
                                                    ),

                                                    const SizedBox(width: 5),

                                                    Expanded(
                                                      child: ElevatedButton(
                                                        style:
                                                            ElevatedButton.styleFrom(
                                                              backgroundColor:
                                                                  Colors.grey,
                                                            ),
                                                        onPressed: () {
                                                          Navigator.pop(
                                                            context,
                                                          );
                                                        },
                                                        child: const Text(
                                                          "Cancel",
                                                          style: TextStyle(
                                                            color: Colors.black,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          );
                                        },
                                      );
                                    },
                                    icon: const Icon(
                                      Icons.edit,
                                      color: Colors.white,
                                    ),
                                  ),

                                  IconButton(
                                    icon: const Icon(
                                      Icons.delete,
                                      color: Colors.red,
                                    ),
                                    onPressed: () async {
                                      showDialog(
                                        context: context,
                                        builder: (context) {
                                          return AlertDialog(
                                            backgroundColor: Colors.black,
                                            title: const Text(
                                              'Delete Note',
                                              style: TextStyle(
                                                color: Colors.white,
                                              ),
                                            ),
                                            content: Column(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                const Text(
                                                  'Are you sure you want to delete this note?',
                                                  textAlign: TextAlign.center,
                                                  style: TextStyle(
                                                    color: Colors.white70,
                                                  ),
                                                ),
                                                const SizedBox(height: 20),
                                                Row(
                                                  children: [
                                                    Expanded(
                                                      child: ElevatedButton(
                                                        onPressed: () async {
                                                          await repo.deleteNote(
                                                            notes[index].id!,
                                                          );
                                                          loadNotes();
                                                          Navigator.pop(
                                                            context,
                                                          );
                                                        },
                                                        style: ElevatedButton.styleFrom(
                                                          backgroundColor:
                                                              const Color.fromARGB(
                                                                189,
                                                                244,
                                                                67,
                                                                54,
                                                              ),
                                                        ),
                                                        child: const Text(
                                                          "Delete",
                                                          style: TextStyle(
                                                            color: Colors.white,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    SizedBox(width: 4),
                                                    Expanded(
                                                      child: ElevatedButton(
                                                        style:
                                                            ElevatedButton.styleFrom(
                                                              backgroundColor:
                                                                  Colors.grey,
                                                            ),
                                                        onPressed: () {
                                                          Navigator.pop(
                                                            context,
                                                          );
                                                        },
                                                        child: Text(
                                                          'Cancel',
                                                          style: TextStyle(
                                                            color: Colors.black,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          );
                                        },
                                      );
                                    },
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
      ),
      floatingActionButton: FloatingActionButton(
        shape: const CircleBorder(),
        backgroundColor: Colors.amber[500],
        child: const Icon(Icons.add, color: Colors.white),
        onPressed: () {
          titleController.clear();
          descriptionController.clear();
          showDialog(
            context: context,
            builder: (context) {
              return AlertDialog(
                backgroundColor: Colors.black,
                title: const Text(
                  'Add Note',
                  style: TextStyle(color: Colors.white),
                ),
                content: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: titleController,
                      style: const TextStyle(color: Colors.white),
                      decoration: const InputDecoration(
                        labelText: "Title",
                        labelStyle: TextStyle(color: Colors.white70),
                      ),
                    ),

                    const SizedBox(height: 10),

                    TextField(
                      controller: descriptionController,
                      maxLines: 7,
                      style: const TextStyle(color: Colors.white),
                      decoration: const InputDecoration(
                        labelText: "Description",
                        labelStyle: TextStyle(color: Colors.white70),
                      ),
                    ),

                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () async {
                              String notetitle = titleController.text.trim();
                              String notedescription = descriptionController
                                  .text
                                  .trim();
                              if (notetitle.isNotEmpty) {
                                await repo.addNote(
                                  NoteModel(
                                    title: notetitle,
                                    description: notedescription,
                                  ),
                                );
                                Navigator.pop(context);
                                loadNotes();
                              }
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.amber[500],
                            ),
                            child: Text(
                              'Add',
                              style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 4),
                        Expanded(
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.grey,
                            ),
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            child: Text(
                              'Cancel',
                              style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
