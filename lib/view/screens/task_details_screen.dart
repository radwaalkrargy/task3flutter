import 'package:flutter/material.dart';
import 'package:flutter_application_5/view/widgets/label.dart';

void main(){
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body:Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFFF0F9FF),Colors.white],
            ),
          ),
          child: Stack(
            children: [
              Positioned(
                top: -50,
                right: -50,
                child: Container(
                  width: 150,
                  height: 150,
                  decoration: BoxDecoration(
                    color: Color(0xFFD1E9FF).withOpacity(0.4), 
                    shape: BoxShape.circle,
                  ),
                ),
              ),

              Positioned(
                bottom: 100,
                left: -80,
                child: Container(
                  width: 200,
                  height: 200,
                  decoration: BoxDecoration(
                    color: Color(0xFFD1E9FF).withOpacity(0.6), 
                    shape: BoxShape.circle,
                  ),
                ),
              ),
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Create New Task",
                        style: TextStyle(
                          fontSize: 28, 
                          fontWeight: FontWeight.bold, 
                          color: Color(0xFF1E3A8A)
                        ),
                      ),
                      const SizedBox(height: 30),

                      label("Task Title"),
                      staticField("Finish the Flutter Assignment", Icons.edit_note),
                      
                      const SizedBox(height: 20),

                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                label("Date"),
                                staticField("April 17, 2026", Icons.calendar_today),
                              ],
                            ),
                          ),
                          const SizedBox(width: 15),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                label("Time"),
                                staticField("10:00 PM", Icons.access_time),
                              ],
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 20),

                      label("Priority Level"),
                      staticField("High Priority (Urgent)", Icons.outlined_flag, iconColor: Colors.red),

                      const SizedBox(height: 20),

                      label("Description"),
                      staticField("Submit the files to the SBS mentors before the deadline.", Icons.description, lines: 3),

                      const Spacer(),

                      Container(
                        width: double.infinity,
                        height: 55,
                        decoration: BoxDecoration(
                          color: const Color(0xFFBECC00),
                          borderRadius: BorderRadius.circular(15),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFFBECC00).withOpacity(0.3),
                              blurRadius: 10,
                              offset: const Offset(0, 5),
                            )
                          ],
                        ),
                        child: const Center(
                          child: Text(
                            "Add Task to List",
                            style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    ],
                  ),
                )
              )
            ],
          )
        )
      ),
    )
  );
}
