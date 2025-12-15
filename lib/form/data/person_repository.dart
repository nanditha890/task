import 'package:task/form/data/database_helper.dart';
import 'package:task/form/model/person_details.dart';

class PersonRepository {
  static const String _tableName = 'persons';

  Future<PersonDetails> insertPerson(PersonDetails person) async {
    final db = await DatabaseHelper.getDB();
    final id = await db.insert(_tableName, person.toMap());
    return person.copyWith(id: id);
  }

  Future<int> deletePerson(int id) async {
    final db = await DatabaseHelper.getDB();
    return await db.delete(_tableName, where: 'id = ?', whereArgs: [id]);
  }

  Future<List<PersonDetails>> getAllPerson() async {
    final db = await DatabaseHelper.getDB();
    final maps = await db.query(_tableName);
    return maps.map((e) => PersonDetails.fromMap(e)).toList();
  }

  Future<void> deleteAllPersons() async {
    final db = await DatabaseHelper.getDB();
    await db.delete(_tableName);
  }

  Future<PersonDetails> updatePerson(PersonDetails person) async {
    final db = await DatabaseHelper.getDB();
    await db.update(
      _tableName,
      person.toMap(),
      where: 'id = ?',
      whereArgs: [person.id],
    );
    return person;
  }
}
