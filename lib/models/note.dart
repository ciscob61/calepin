/// Modèle représentant une note dans Calepin.
class Note {

  final int? id;
  final String title;
  final String content;
  final String date;

  Note({
    this.id,
    required this.title,
    required this.content,
    required this.date,
  });


  /// Conversion objet -> Map SQLite
  Map<String, dynamic> toMap() {

    return {
      'id': id,
      'title': title,
      'content': content,
      'date': date,
    };

  }


  /// Conversion Map SQLite -> Objet Note
  factory Note.fromMap(Map<String, dynamic> map) {

    return Note(
      id: map['id'],
      title: map['title'],
      content: map['content'],
      date: map['date'],
    );

  }

}