import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_drift_notes/data/notes.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

//Cette ligne indique a dart que
// ce fichier fais partie de la meme bibliothèque que app_database.dart
part 'app_database.g.dart';

@DriftDatabase(tables: [Notes])
class AppDatabase extends _$AppDatabase {
  // Singleton instance
  static final AppDatabase _instance = AppDatabase._internal();
  factory AppDatabase() => _instance;

  AppDatabase._internal() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  // Récupérer toutes les notes en temps réel
  Stream<List<Note>> watchAllNotes() => select(notes).watch();

  // Ajouter ou mettre à jour une note
  Future<void> saveNote(Note note) => into(notes).insertOnConflictUpdate(
        NotesCompanion.insert(
          id: note.id,
          title: note.title,
          content: note.content,
          createdAt: note.createdAt,
        ),
      );

  // Supprimer une note
  Future<void> deleteNote(String id) =>
      (delete(notes)..where((t) => t.id.equals(id))).go();
}

//on indique à Drift comment ouvrir la base SQLite.
LazyDatabase _openConnection() => LazyDatabase(() async {
  final dir = await getApplicationDocumentsDirectory();
  final file = File(p.join(dir.path, 'my_database.sqlite'));
  return NativeDatabase.createInBackground(file);
});
