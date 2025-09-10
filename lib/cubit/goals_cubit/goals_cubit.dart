import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:goals_notes/cubit/goals_cubit/goals_state.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class GoalsCubit extends Cubit<GoalsState> {
  GoalsCubit() : super(InitialState());

  static GoalsCubit get(context) => BlocProvider.of<GoalsCubit>(context);
  var addTextController = TextEditingController();

  Future<Database> initSql() async {
    var databasePath = await getDatabasesPath();

    String path = join(databasePath, 'goals.db');
    print("Database path: $path");
    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async => await db.execute(
        'CREATE TABLE Goals (id INTEGER PRIMARY KEY, name TEXT)',
      ),
    );
  }

  List<Map> goalsList = [];
  getData() async {
    var databasePath = await getDatabasesPath();
    String path = join(databasePath, 'goals.db');
    Database db = await openDatabase(path);
    await db
        .rawQuery('SELECT * FROM Goals')
        .then((value) {
          goalsList = value;
          emit(GetDataSuccess());
        })
        .catchError((e) {
          emit(GetDataFailure());
          print(e.toString());
        });
    db.close();
  }

  insertData({required String name}) async {
    var databasePath = await getDatabasesPath();
    String path = join(databasePath, 'goals.db');
    Database db = await openDatabase(path);
    await db
        .rawInsert('INSERT INTO Goals(name) VALUES(?)', [name])
        .then((value) {
          emit(InsertDataSuccess());
        })
        .catchError((e) {
          emit(InsertDataFailure());
          print(e.toString());
        });

    db.close();
  }

  removeData(int id) async {
    var databasePath = await getDatabasesPath();
    String path = join(databasePath, 'goals.db');
    Database db = await openDatabase(path);

    await db
        .rawDelete('DELETE FROM Goals WHERE id = ?', [id])
        .then((value) {
          emit(RemovetDataSuccess());
        })
        .catchError((e) {
          emit(RemoveDataFailure());
          print(e.toString());
        });
  }

  ////////////////////////update ////////////////////
  updateData({required int id, required String name}) async {
    var databasePath = await getDatabasesPath();
    String path = join(databasePath, 'goals.db');
    Database db = await openDatabase(path);
    print("Database opened for updateData");

    await db
        .rawUpdate('UPDATE Goals SET name = ? WHERE id = ?', [name, id])
        .then((value) {
          print("Updated rows count: $value");
          emit(UpdateDataSuccess());
        })
        .catchError((e) {
          emit(UpdateDataFailure());
          print("Error in updateData: ${e.toString()}");
        });

    db.close();
  }
}
