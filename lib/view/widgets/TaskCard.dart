import 'package:flutter/material.dart';

class TaskCard extends StatelessWidget{
  final String title;
  final String time;
  final bool isCompleted;
  final int importance;
  const TaskCard({
    super.key, 
    required this.title, 
    required this.time,
    this.isCompleted = false,
    required this.importance,
  });

@override
  Widget build(BuildContext context){
    return Container(
      margin: const EdgeInsets.only(bottom: 16), 
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.9),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color:isCompleted ? Colors.grey : Color(0xFF1E3A8A),
                  decoration: isCompleted ? TextDecoration.lineThrough : TextDecoration.none,
                ),
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  Text(
                    time,
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey[500],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(
                      color: getPriorityColor(importance+1), 
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: getPriorityColor(importance+1).withOpacity(0.3),
                          blurRadius: 4,
                          spreadRadius: 1,
                        )
                      ],
                    ),
                  ),
                ],
              ),
              
              
            ],
          ),
        ),
        if(isCompleted)...[
          Container(
            width: 26,
            height: 26,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0xFF4CAF50), width: 2),
            ),
            child: const Icon(Icons.check, size: 18, color: Color(0xFF4CAF50)),
          ),
        ],
        if(!isCompleted) ...[
          Container(
            width: 26,
            height: 26,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0xFFBDBDBD), width: 2),
            ),
            child: const Icon(Icons.check, size: 18, color: Color(0xFFBDBDBD)),
          ),
        ],
        const SizedBox(width: 15),
        Icon(Icons.more_vert, color: Color(0xFF1E3A8A)),
      ],
    ),
  );
}
Color getPriorityColor(int priority) {
  switch (priority) {
    case 1: return Colors.red;        // عاجل ومهم
    case 2: return Colors.blue;       // مهم وغير عاجل
    case 3: return Colors.orange;     // عاجل وغير مهم
    default: return Colors.grey;      // غير عاجل وغير مهم
  }
}
}