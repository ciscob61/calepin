import 'dart:io';

import 'package:flutter/material.dart';

import '../database/database_manager.dart';
import '../models/note.dart';
import '../services/export_service.dart';

/// Écran de modification d'une note
class EditNote extends StatefulWidget {
  final Note note;

  const EditNote({
    super.key,
    required this.note,
  });

  @override
  State<EditNote> createState() => _EditNoteState();
}

class _EditNoteState extends State<EditNote> {
  late TextEditingController titleController;
  late TextEditingController contentController;

  @override
  void initState() {
    super.initState();

    titleController = TextEditingController(
      text: widget.note.title,
    );

    contentController = TextEditingController(
      text: widget.note.content,
    );
  }

  @override
  void dispose() {
    titleController.dispose();
    contentController.dispose();
    super.dispose();
  }

  // ==========================
  // Mettre à jour la note
  // ==========================
  Future<void> updateNote() async {
    if (titleController.text.trim().isEmpty ||
        contentController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Veuillez remplir tous les champs."),
        ),
      );
      return;
    }

    final note = Note(
      id: widget.note.id,
      title: titleController.text.trim(),
      content: contentController.text.trim(),
      date: widget.note.date,
    );

    await DatabaseManager.instance.update(note);

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Note mise à jour avec succès."),
      ),
    );

    Navigator.pop(context);
  }

  // ==========================
  // Export PDF + partage
  // ==========================
  Future<void> exportPDF() async {
    if (titleController.text.trim().isEmpty ||
        contentController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Impossible d'exporter une note vide."),
        ),
      );
      return;
    }

    final note = Note(
      id: widget.note.id,
      title: titleController.text.trim(),
      content: contentController.text.trim(),
      date: widget.note.date,
    );

    final File file = await ExportService.exportPDF(note);

    await ExportService.shareFile(file);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Modifier la note"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // ==========================
            // Champ titre
            // ==========================
            TextField(
              controller: titleController,
              decoration: const InputDecoration(
                labelText: "Titre",
                prefixIcon: Icon(Icons.title),
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 16),

            // ==========================
            // Champ contenu
            // ==========================
            Expanded(
              child: TextField(
                controller: contentController,
                expands: true,
                maxLines: null,
                textAlignVertical: TextAlignVertical.top,
                decoration: const InputDecoration(
                  labelText: "Contenu",
                  alignLabelWithHint: true,
                  border: OutlineInputBorder(),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // ==========================
            // Bouton Enregistrer
            // ==========================
            SizedBox(
              width: double.infinity,
              height: 50,
              child: FilledButton.icon(
                onPressed: updateNote,
                icon: const Icon(Icons.save),
                label: const Text("Mettre à jour"),
              ),
            ),

            const SizedBox(height: 12),

            // ==========================
            // Bouton Export PDF
            // ==========================
            SizedBox(
              width: double.infinity,
              height: 50,
              child: OutlinedButton.icon(
                onPressed: exportPDF,
                icon: const Icon(Icons.picture_as_pdf),
                label: const Text("Exporter en PDF"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}