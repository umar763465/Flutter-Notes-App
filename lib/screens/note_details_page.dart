import 'package:flutter/material.dart';
import 'package:notes/database/local/note_model.dart';

class NoteDetailsPage extends StatelessWidget {

  final NoteModel note;

  const NoteDetailsPage({super.key, required this.note});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black87,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Container(
            padding: const EdgeInsets.all(25),
            width: double.infinity,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  note.title,
                  style: const TextStyle(
                    fontSize: 24,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
          
                const SizedBox(height: 20),
          
                Text(
                  note.description,
                  style: const TextStyle(
                    fontSize: 18,
                    color: Color.fromARGB(195, 255, 255, 255),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}