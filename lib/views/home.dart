import 'package:flutter/material.dart';

import '../database/database_manager.dart';
import '../models/note.dart';
import '../composants/note_card.dart';

import 'add_note.dart';
import 'edit_note.dart';


/// Écran principal de Calepin
class Home extends StatefulWidget {

  const Home({super.key});


  @override
  State<Home> createState() => _HomeState();

}



class _HomeState extends State<Home> {


  // Liste des notes récupérées depuis SQLite
  List<Note> notes = [];



  @override
  void initState() {

    super.initState();

    loadNotes();

  }




  // ==================================
  // Charger les notes depuis SQLite
  // ==================================

  Future<void> loadNotes() async {


    final result = await DatabaseManager.instance.readAllNotes();


    setState(() {

      notes = result;

    });


  }





  // ==================================
  // Supprimer une note
  // ==================================

  Future<void> deleteNote(int id) async {


    await DatabaseManager.instance.delete(id);


    loadNotes();


  }





  @override
  Widget build(BuildContext context) {


    return Scaffold(


      backgroundColor: Colors.white,



      appBar: AppBar(


        title: const Text(

          "Calepin",

        ),



        actions: [


          IconButton(

            icon: const Icon(

              Icons.add_circle_outline,

            ),



            onPressed: () async {


              await Navigator.push(


                context,


                MaterialPageRoute(


                  builder: (context) => const AddNote(),


                ),


              );



              // Actualisation après ajout
              loadNotes();


            },


          ),


        ],


      ),





      body: notes.isEmpty



          ? const Center(


              child: Text(

                "Aucune note pour le moment",

                style: TextStyle(

                  fontSize: 16,

                ),

              ),


            )




          : ListView.builder(


              padding: const EdgeInsets.all(16),


              itemCount: notes.length,



              itemBuilder: (context, index) {



                final note = notes[index];




                return NoteCard(



                  title: note.title,


                  content: note.content,


                  date: note.date,





                  // ==========================
                  // Modifier une note
                  // ==========================

                  onTap: () async {



                    await Navigator.push(


                      context,


                      MaterialPageRoute(


                        builder: (context) => EditNote(

                          note: note,

                        ),


                      ),


                    );



                    // Recharge après modification

                    loadNotes();



                  },






                  // ==========================
                  // Supprimer une note
                  // ==========================

                  onDelete: () {


                    deleteNote(

                      note.id!,

                    );


                  },



                );


              },


            ),



    );


  }


}