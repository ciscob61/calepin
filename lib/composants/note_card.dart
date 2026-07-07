import 'package:flutter/material.dart';


/// Composant représentant une carte de note
class NoteCard extends StatelessWidget {

  final String title;
  final String content;
  final String date;

  // Action quand on clique sur la note
  final VoidCallback? onTap;

  // Action suppression
  final VoidCallback? onDelete;


  const NoteCard({

    super.key,

    required this.title,

    required this.content,

    required this.date,

    this.onTap,

    this.onDelete,

  });



  @override
  Widget build(BuildContext context) {

    return InkWell(

      onTap: onTap,

      borderRadius: BorderRadius.circular(12),


      child: Container(

        margin: const EdgeInsets.only(bottom: 12),

        padding: const EdgeInsets.all(16),


        decoration: BoxDecoration(

          color: Colors.white,

          borderRadius: BorderRadius.circular(12),


          border: Border.all(

            color: Colors.grey.shade300,

          ),


          boxShadow: [

            BoxShadow(

              color: Colors.black.withValues(alpha: 0.05),

              blurRadius: 6,

              offset: const Offset(0, 3),

            ),

          ],

        ),



        child: Column(

          crossAxisAlignment: CrossAxisAlignment.start,


          children: [


            // ==========================
            // TITRE + SUPPRESSION
            // ==========================

            Row(

              mainAxisAlignment: MainAxisAlignment.spaceBetween,


              children: [


                Expanded(

                  child: Text(

                    title,

                    style: const TextStyle(

                      fontSize: 17,

                      fontWeight: FontWeight.bold,

                    ),

                  ),

                ),



                IconButton(

                  onPressed: onDelete,

                  icon: const Icon(

                    Icons.delete_outline,

                    color: Colors.red,

                  ),

                ),

              ],

            ),



            const SizedBox(height: 8),



            // ==========================
            // CONTENU
            // ==========================

            Text(

              content,

              maxLines: 3,

              overflow: TextOverflow.ellipsis,


              style: TextStyle(

                color: Colors.grey[700],

                fontSize: 14,

              ),

            ),



            const SizedBox(height: 10),



            // ==========================
            // DATE
            // ==========================

            Text(

              date,

              style: TextStyle(

                fontSize: 12,

                color: Colors.grey[600],

              ),

            ),


          ],

        ),

      ),

    );

  }

}