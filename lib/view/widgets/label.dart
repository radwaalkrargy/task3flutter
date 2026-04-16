import 'package:flutter/material.dart';

Widget label(String text) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 8.0, left: 4),
    child: Text(text, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.grey)),
  );
}

Widget staticField(String text, IconData icon, {int lines = 1, Color iconColor = const Color(0xFF1E3A8A)}) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
    decoration: BoxDecoration(
      color: Colors.white.withOpacity(0.9),
      borderRadius: BorderRadius.circular(15),
      border: Border.all(color: Colors.blue.withOpacity(0.1)),
    ),
    child: Row(
      crossAxisAlignment: lines > 1 ? CrossAxisAlignment.start : CrossAxisAlignment.center,
      children: [
        Icon(icon, color: iconColor, size: 22),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(fontSize: 15, color: Color(0xFF1E3A8A)),
            maxLines: lines,
          ),
        ),
      ],
    ),
  );
}

Widget buildCircle(double opacity) {
    return Container(
      width: 180,
      height: 180,
      decoration: BoxDecoration(
        color: const Color(0xFFD1E9FF).withOpacity(opacity),
        shape: BoxShape.circle,
      ),
    );
}
