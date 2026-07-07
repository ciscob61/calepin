import 'package:flutter/material.dart';

import '../database/database_manager.dart';
import '../models/note.dart';



/// Écran permettant de créer une nouvelle note
class AddNote extends StatefulWidget {

  const AddNote({super.key});


  @override
  State<AddNote> createState() => _AddNoteState();

}



class _AddNoteState extends State<AddNote> {


  final titleController = TextEditingController();

  final contentController = TextEditingController();



  @override
  void dispose() {

    titleController.dispose();

    contentController.dispose();

    super.dispose();

  }




  // =============================
  // Enregistrer la note
  // =============================

  Future<void> saveNote() async {


    if (titleController.text.trim().isEmpty ||
        contentController.text.trim().isEmpty) {


      return;

    }



    final note = Note(

      title: titleController.text.trim(),

      content: contentController.text.trim(),

      date: DateTime.now()
          .toString()
          .split(" ")[0],

    );



    await DatabaseManager.instance.create(note);



    if (mounted) {

      Navigator.pop(context);

    }


  }





  @override
  Widget build(BuildContext context) {


    return Scaffold(


      appBar: AppBar(

        title: const Text(
          "Nouvelle note",
        ),

      ),



      body: Padding(

        padding: const EdgeInsets.all(16),


        child: Column(


          children: [



            // ==========================
            // Titre
            // ==========================

            TextField(

              controller: titleController,


              decoration: const InputDecoration(

                labelText: "Titre",

                border: OutlineInputBorder(),

                prefixIcon: Icon(
                  Icons.title,
                ),

              ),

            ),




            const SizedBox(height:16),




            // ==========================
            // Contenu
            // ==========================

            Expanded(

              child: TextField(

                controller: contentController,


                maxLines: null,

                expands: true,


                decoration: const InputDecoration(

                  labelText: "Votre note",

                  border: OutlineInputBorder(),

                  alignLabelWithHint: true,

                ),

              ),

            ),




            const SizedBox(height:16),




            // ==========================
            // Bouton enregistrer
            // ==========================

            SizedBox(

              width: double.infinity,


              child: FilledButton(

                onPressed: saveNote,


                child: const Text(
                  "Enregistrer",
                ),

              ),

            ),



          ],


        ),

      ),


    );


  }


}