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

  //Pour chaque instance de AppDatabase, on fournit la connexion a la bd
  // au constructeur de sa classe paretnte
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;
}

//on indique à Drift comment ouvrir la base SQLite.
LazyDatabase _openConnection() => LazyDatabase(() async {
  final dir = await getApplicationDocumentsDirectory();
  final file = File(p.join(dir.path, 'my_database.sqlite'));
  return NativeDatabase.createInBackground(file);
});
