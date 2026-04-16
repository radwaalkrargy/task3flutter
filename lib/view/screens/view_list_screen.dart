import 'package:flutter/material.dart';
import 'package:flutter_application_5/view/widgets/TaskCard.dart';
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
                    color: Color(0xFFD1E9FF).withOpacity(0.4), 
                    shape: BoxShape.circle,
                  ),
                ),
              ),
              SafeArea(child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Hello, Radwa!",
                              style: TextStyle(
                                fontSize: 30,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF1E3A8A), 
                              ),
                            ),
                            const SizedBox(height: 5),
                            Text(
                              "You have 5 tasks today",
                              style: TextStyle(fontSize: 18, color: Color(0xFFBECC00)),
                            ),
                          ],
                        ),
                        SizedBox(width: 150,),
                        Column(
                          children: [
                            Icon(Icons.calendar_month_outlined , size: 50, color: Color(0xFFBECC00),),
                            Text("16/4/2026" , style: TextStyle(color: Color(0xFF1E3A8A) , fontSize: 16),),
                          ],
                        ),
                        
                      ]
                    ),
                    SizedBox(height: 30),
                    Expanded(
                      child: ListView.builder(
                        itemCount: 7, 
                        itemBuilder: (context, index) {
                          return TaskCard(
                            title: "Task Number ${index + 1}", 
                            time: "10:00 AM",
                            isCompleted: index % 2 == 0, 
                            importance: index%4,
                          );
                        },
                      ),
                    ),
                  ]
                )
              )
              )
            ],
          )
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {},
          backgroundColor: const Color(0xFFBECC00), 
          elevation: 8, 
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18), 
          ),
          child: const Icon(
            Icons.add_rounded, 
            color: Colors.white, 
            size: 35, 
          ),
        ),
      ),
    )
  );
}
      