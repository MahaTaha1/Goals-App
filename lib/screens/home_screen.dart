import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:goals_notes/color/my_color.dart';
import 'package:goals_notes/cubit/goals_cubit/goals_cubit.dart';
import 'package:goals_notes/cubit/goals_cubit/goals_state.dart';
import 'package:goals_notes/widgets/goals_item.dart';
import 'package:goals_notes/widgets/no_goals.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  List<dynamic> goals = [
    'Maha ',
    'Ali',
    'Mohamed',
    'Sara',
    'Salma',
    "lalla",
    "bobobo",
  ];

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GoalsCubit()
        ..initSql()
        ..getData(),

      child: BlocConsumer<GoalsCubit, GoalsState>(
        listener: (context, state) {
          if (state is InsertDataSuccess) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text('Added Successfully')));
          }
        },
        builder: (context, state) {
          return Scaffold(
            backgroundColor: MyColor.greyColor50,

            appBar: AppBar(
              elevation: 0,
              toolbarHeight: 80,
              flexibleSpace: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [MyColor.mainColor700, MyColor.mainColor900],
                  ),
                ),
              ),
              title: Center(
                child: Column(
                  children: [
                    Text(
                      'My Goals',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: MyColor.white,
                        letterSpacing: 2,
                      ),
                    ),

                    Text(
                      'Track your Progress',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w300,
                        color: MyColor.greyColor100,
                        letterSpacing: 1,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            body: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Container(
                    padding: EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [MyColor.mainColor100, MyColor.mainColor50],
                      ),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: MyColor.mainColor,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Icon(
                            Icons.track_changes,
                            color: MyColor.white,
                          ),
                        ),
                        SizedBox(width: 15),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${GoalsCubit.get(context).goalsList.length} Goals',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: MyColor.mainColor800,
                              ),
                            ),

                            Text(
                              'Keep pushing forward!',
                              style: TextStyle(
                                fontSize: 14,
                                color: MyColor.greyColor,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 25),

                  Expanded(
                    child: GoalsCubit.get(context).goalsList.isEmpty
                        ? NoGoals()
                        : ListView.builder(
                            itemCount: GoalsCubit.get(context).goalsList.length,
                            itemBuilder: (context, Index) {
                              return goalItem(
                                context,
                                GoalsCubit.get(context).goalsList[Index]['id'],
                                GoalsCubit.get(
                                  context,
                                ).goalsList[Index]['name'],
                              );
                            },
                          ),
                  ),
                ],
              ),
            ),
            floatingActionButton: Container(
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: MyColor.mainColor.withOpacity(0.3),
                    spreadRadius: 2,
                    blurRadius: 8,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: FloatingActionButton.extended(
                backgroundColor: MyColor.mainColor600,
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (_) => Dialog(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(25),
                      ),
                      elevation: 16,
                      child: Container(
                        padding: EdgeInsets.all(24),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              padding: EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: MyColor.mainColor50,
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    padding: EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                      color: MyColor.mainColor600,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Icon(
                                      Icons.add_task,
                                      color: MyColor.white,
                                      size: 20,
                                    ),
                                  ),
                                  SizedBox(width: 25),
                                  Text(
                                    'Add New Goal',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 18,
                                      color: MyColor.mainColor800,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            SizedBox(height: 15),
                            TextFormField(
                              controller: GoalsCubit.get(
                                context,
                              ).addTextController,
                              decoration: InputDecoration(
                                hintText: 'What do you want to acheive',
                                hintStyle: TextStyle(
                                  color: MyColor.greyColor400,
                                  fontSize: 16,
                                ),
                                filled: true,
                                fillColor: MyColor.greyColor50,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(15),
                                  borderSide: BorderSide.none,
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(15),
                                  borderSide: BorderSide(
                                    color: MyColor.mainColor400,
                                    width: 2,
                                  ),
                                ),
                                contentPadding: EdgeInsets.all(16),
                                prefixIcon: Icon(
                                  Icons.edit_outlined,
                                  color: MyColor.greyColor400,
                                ),
                              ),
                            ),
                            SizedBox(height: 15),

                            Row(
                              children: [
                                Expanded(
                                  child: ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: MyColor.greyColor100,
                                      foregroundColor: MyColor.greyColor600,
                                      padding: EdgeInsets.symmetric(
                                        vertical: 16,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadiusGeometry.circular(12),
                                      ),
                                    ),
                                    onPressed: () {
                                      Navigator.pop(context);
                                    },
                                    child: Text(
                                      'Cancel',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(width: 10),
                                Expanded(
                                  child: ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: MyColor.mainColor,
                                      foregroundColor: MyColor.white,
                                      padding: EdgeInsets.symmetric(
                                        vertical: 16,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadiusGeometry.circular(12),
                                      ),
                                    ),
                                    onPressed: () {
                                      if (GoalsCubit.get(context)
                                          .addTextController
                                          .text
                                          .trim()
                                          .isNotEmpty) {
                                        GoalsCubit.get(context).insertData(
                                          name: GoalsCubit.get(
                                            context,
                                          ).addTextController.text.trim(),
                                        );

                                        GoalsCubit.get(
                                          context,
                                        ).addTextController.text = '';
                                        GoalsCubit.get(context).getData();
                                        Navigator.pop(context);
                                      }
                                    },
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Icon(Icons.add, size: 18),
                                        Text(
                                          'Add Goal',
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                  //////here
                },
                icon: Icon(Icons.add, color: MyColor.white),
                label: Text(
                  'Add Goal',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: MyColor.white,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
