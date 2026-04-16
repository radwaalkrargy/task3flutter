import 'package:flutter/material.dart';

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
                  width: 200,
                  height: 200,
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
                  width: 150,
                  height: 150,
                  decoration: BoxDecoration(
                    color: Color(0xFFD1E9FF).withOpacity(0.6), 
                    shape: BoxShape.circle,
                  ),
                ),
              ),
              Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      'assets/images/logo2.png',
                      height: 150,
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text("Welcome Back" , style: TextStyle(color: Color(0xFF1E3A8A) , fontSize: 40 , fontWeight: FontWeight.bold),),
                        Text("Sign in to continue planning" , style: TextStyle(color: Color(0xFF1E3A8A) , fontSize: 22 , fontWeight: FontWeight.w300),),
                        SizedBox(height: 30,)
                      ],
                    ),
                    Container(
                      width: 300,
                      height: 50,
                      decoration: BoxDecoration(borderRadius: BorderRadius.circular(20) , border: Border.all(color: Color(0xFFD1E9FF) , ) ,color: Color(0xFFD1E9FF)),
                      child: Row(
                        children: [
                          SizedBox(width: 20,),
                          Text("Email Address" , style: TextStyle(color: Colors.blueGrey),),
                          SizedBox(width: 140,),
                          Icon(Icons.email_outlined),
                        ],
                      )
                    ),

                    SizedBox(height: 20,),

                    Container(
                      width: 300,
                      height: 50,
                      decoration: BoxDecoration(borderRadius: BorderRadius.circular(20) , border: Border.all(color: Color(0xFFD1E9FF) , ) ,color: Color(0xFFD1E9FF)),
                      child: Row(
                        children: [
                          SizedBox(width: 20,),
                          Text("Password" , style: TextStyle(color: Colors.blueGrey),),
                          SizedBox(width: 170,),
                          Icon(Icons.lock),
                        ],
                      )
                    ),

                    Container(
                      width: 300,
                      height: 50,
                      child: Row(
                        children: [
                          Icon(Icons.check_box_outlined), 
                          SizedBox(width: 5,),
                          Text("Remember me" , style: TextStyle(fontWeight: FontWeight.bold)),
                          SizedBox(width: 55,),
                          Text("Forgot Password?" , style: TextStyle(decoration: TextDecoration.underline ,decorationColor: Color(0xFFBECC00) , decorationThickness: 1.5,color: Color(0xFFBECC00) , fontWeight: FontWeight.w500),)
                        ],
                      )
                    ),

                    SizedBox(height: 30,),

                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFBECC00),
                        foregroundColor: Colors.white,
                        minimumSize: const Size(300, 55),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20), 
                        ),
                      ),
                      child: const Text("Sign in" , style: TextStyle(fontSize: 18, ),),
                    ),

                    Container(
                      width: 300,
                      height: 50,
                      child: Row(
                          children: [
                            SizedBox(width: 50,),
                            Text("Don't have an account?" , style: TextStyle(color: Colors.grey),),
                            SizedBox(width: 5,),
                            Text("Sign up" , style: TextStyle(decoration: TextDecoration.underline ,decorationColor: Color(0xFFBECC00) , decorationThickness: 1.5,color: Color(0xFFBECC00) ),)
                          ],
                        ),
                      ),
                  ],
                ),
              )
            ]
          )
        )
      )
    )
  );
}