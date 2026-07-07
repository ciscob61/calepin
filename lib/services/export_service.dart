import 'dart:io';

import 'package:path_provider/path_provider.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:share_plus/share_plus.dart';

import '../models/note.dart';



/// Service de gestion des exports et du partage
class ExportService {



  // ==========================
  // Export TXT
  // ==========================

  static Future<File> exportTXT(Note note) async {


    final directory =
        await getTemporaryDirectory();



    final file = File(
      '${directory.path}/${note.title}.txt',
    );



    await file.writeAsString(
      '''
${note.title}

${note.content}

Date : ${note.date}
''',
    );



    return file;

  }





  // ==========================
  // Export PDF
  // ==========================

  static Future<File> exportPDF(Note note) async {


    final pdf = pw.Document();



    pdf.addPage(

      pw.Page(

        build: (context) {

          return pw.Column(

            crossAxisAlignment:
                pw.CrossAxisAlignment.start,


            children: [

              pw.Text(

                note.title,

                style: pw.TextStyle(

                  fontSize: 24,

                ),

              ),



              pw.SizedBox(
                height: 20,
              ),



              pw.Text(
                note.content,
              ),



              pw.SizedBox(
                height: 20,
              ),



              pw.Text(
                "Date : ${note.date}",
              ),

            ],

          );

        },

      ),

    );




    final directory =
        await getTemporaryDirectory();



    final file = File(

      '${directory.path}/${note.title}.pdf',

    );



    await file.writeAsBytes(

      await pdf.save(),

    );



    return file;


  }

  // ==========================
  // Partage fichier
  // ==========================

  static Future<void> shareFile(File file) async {


    await Share.shareXFiles(

      [

        XFile(

          file.path,

        ),

      ],

    );


  }



}