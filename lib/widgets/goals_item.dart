import 'package:flutter/material.dart';
import 'package:goals_notes/color/my_color.dart';
import 'package:goals_notes/cubit/goals_cubit/goals_cubit.dart';

Widget goalItem(context, id, goalName) => Padding(
  padding: const EdgeInsets.only(bottom: 10),
  child: InkWell(
    onTap: () {
      ///////////////////////////show Dialogu  on Item/////////////////////////////////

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
                    borderRadius: BorderRadius.circular(15),
                    color: Colors.red.shade50,
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.redAccent,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(Icons.edit, color: MyColor.white, size: 20),
                      ),
                      SizedBox(width: 25),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Manage Goal',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                              color: Colors.red,
                            ),
                          ),

                          Text(
                            'What would you like to do?',
                            style: TextStyle(color: MyColor.greyColor600),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 15),
                TextFormField(
                  decoration: InputDecoration(
                    hintText: '${goalName}',
                    hintStyle: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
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
                    prefix: Row(
                      mainAxisSize:
                          MainAxisSize.min, // عشان الـ Row ياخد أقل مساحة ممكنة
                      children: [
                        Container(
                          padding: EdgeInsets.all(8),

                          decoration: BoxDecoration(
                            color: MyColor.mainColor,
                            shape: BoxShape.circle,
                          ),
                          child: Text(
                            '# ${id}',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: MyColor.white,
                            ),
                          ),
                        ),
                        SizedBox(width: 10), // مسافة بين #1 والنص
                      ],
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
                          padding: EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.circular(12),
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
                          backgroundColor: Colors.redAccent,
                          foregroundColor: MyColor.white,
                          padding: EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.circular(12),
                          ),
                        ),
                        onPressed: () {
                          GoalsCubit.get(context).removeData(id);
                          GoalsCubit.get(context).getData();
                          Navigator.pop(context);
                        },
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.delete_outline, size: 18),
                            Text(
                              'Remove',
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

      ///////////////////////////////////////////////////////////////////
    },
    child: Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: MyColor.mainColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: MyColor.mainColor300,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Icon(Icons.flag, color: MyColor.white),
          ),
          SizedBox(width: 15),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${goalName}',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: MyColor.white,
                ),
              ),

              Text(
                'Goal # ${id}',
                style: TextStyle(fontSize: 14, color: MyColor.white),
              ),
            ],
          ),
          Spacer(),
          IconButton(
            //////////////////////////////////////////////////////////////////////
            onPressed: () {
              TextEditingController updateController = TextEditingController(
                text: goalName,
              );

              showDialog(
                context: context,
                builder: (_) => Dialog(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          "Update Goal",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: MyColor.mainColor800,
                          ),
                        ),
                        SizedBox(height: 20),

                        TextFormField(
                          controller: updateController,
                          decoration: InputDecoration(
                            hintText: "Enter new goal name",
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            contentPadding: EdgeInsets.all(16),
                          ),
                        ),

                        SizedBox(height: 20),

                        Row(
                          children: [
                            Expanded(
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: MyColor.greyColor100,
                                  foregroundColor: MyColor.greyColor600,
                                ),
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                                child: Text("Cancel"),
                              ),
                            ),
                            SizedBox(width: 10),
                            Expanded(
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: MyColor.mainColor,
                                  foregroundColor: MyColor.white,
                                ),
                                onPressed: () {
                                  if (updateController.text.trim().isNotEmpty) {
                                    GoalsCubit.get(context).updateData(
                                      id: id,
                                      name: updateController.text.trim(),
                                    );
                                    GoalsCubit.get(context).getData();
                                    Navigator.pop(context);
                                  }
                                },
                                child: Text("Update"),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },

            //////////////////////////////////////////////////////
            icon: Icon(Icons.arrow_forward_ios, color: MyColor.white),
          ),
          // Icon(Icons.arrow_forward_ios),
        ],
      ),
    ),
  ),
);
