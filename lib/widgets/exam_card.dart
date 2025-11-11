import 'package:flutter/material.dart';
import '../models/exam.dart';

class ExamCard extends StatelessWidget {
  final Exam exam;
  final VoidCallback onTap;

  const ExamCard({
    super.key,
    required this.exam,
    required this.onTap,
  });

  bool get isPast => exam.isPast;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              color: isPast ? Colors.grey.shade100 : Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: isPast
                    ? Colors.grey.shade300
                    : Colors.deepOrange.shade200,
                width: 1.2,
              ),
              boxShadow: [
                if (!isPast)
                  BoxShadow(
                    color: Colors.deepOrange.withOpacity(0.1),
                    blurRadius: 6,
                    offset: const Offset(2, 3),
                  ),
              ],
            ),
            padding: const EdgeInsets.all(12),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  isPast ? Icons.history : Icons.event,
                  color: isPast ? Colors.grey : Colors.deepOrange,
                  size: 28,
                ),
                const SizedBox(height: 8),
                Text(
                  exam.subject,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: isPast ? Colors.grey.shade600 : Colors.black87,
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.calendar_today,
                        size: 14, color: Colors.deepOrange),
                    const SizedBox(width: 4),
                    Text(
                      exam.formattedDate,
                      style: TextStyle(
                        fontSize: 13,
                        color:
                        isPast ? Colors.grey.shade600 : Colors.black87,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.access_time,
                        size: 14, color: Colors.deepOrange),
                    const SizedBox(width: 4),
                    Text(
                      exam.formattedTime,
                      style: TextStyle(
                        fontSize: 13,
                        color:
                        isPast ? Colors.grey.shade600 : Colors.black87,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          if (isPast)
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.6),
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
