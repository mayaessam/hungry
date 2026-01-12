import 'package:flutter/material.dart';

class ToppingCard extends StatelessWidget {
  final String imagePath;
  final String label;
  final VoidCallback onAdd;

  const ToppingCard({
    super.key,
    required this.imagePath,
    required this.label,
    required this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 97,
      height: 87,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Colors.white, // white top background
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 6,
            offset: const Offset(0, 3),
          )
        ],
      ),
      child: Column(
        children: [
          // upper white area (image)
          Expanded(
            flex: 2,
            child: Center(
              child: Image.asset(
                imagePath,
                fit: BoxFit.contain,
                height: 45,
              ),
            ),
          ),
          // bottom brown area (label + add button)
          Expanded(
            flex: 1,
            child: Container(
              decoration: const BoxDecoration(
                color: Color(0xFF3B2F2F), // brown bottom
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(16),
                  bottomRight: Radius.circular(16),
                ),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    label,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                    ),
                  ),
                  GestureDetector(
                    onTap: onAdd,
                    child: const CircleAvatar(
                      radius: 10,
                      backgroundColor: Colors.redAccent,
                      child: Icon(Icons.add, size: 14, color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
