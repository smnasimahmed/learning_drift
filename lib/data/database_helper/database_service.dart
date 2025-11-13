import 'package:blog_drift_app/data/local/drift_database.dart';

class DatabaseService {
  static final AppDatabase _db = AppDatabase();

  static AppDatabase get instance => _db;
}
