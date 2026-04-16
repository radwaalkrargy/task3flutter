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

              Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    TweenAnimationBuilder(
                      tween: Tween<double>(begin: 0, end: 1),
                      duration: const Duration(seconds: 1),
                      builder: (context, double value, child) {
                        return Opacity(
                          opacity: value,
                          child: Padding(
                            padding: EdgeInsets.only(top: (1 - value) * 50),
                            child: child,
                          ),
                        );
                      },
                      child: Image.asset(
                        'assets/images/logo2.png',
                        height: 350,
                      ),
                    ),
                    
                    const SizedBox(height: 0), 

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
                      child: const Text("Get Started" , style: TextStyle(fontSize: 18,),),
                    ),
                  ],
                ),
              ),
            ],
          )
          
        )
      ),
    )
  );
}
