import 'package:flutter/material.dart';
import '../../data/models/week_model.dart';

class WeekCard extends StatelessWidget {
  final WeekModel week;
  final bool isSelected; // شيلنا required من هنا وخليناها مرنة

  const WeekCard({
    super.key,
    required this.week,
    this.isSelected =
        false, // هنا عطيناها قيمة افتراضية false عشان لو اتستدعت قديم أو جديد ما تضربش
  });

  @override
  Widget build(BuildContext context) {
    // حساب أعداد العناصر بداخل الكارت الرأسي الصغير
    int videos = week.content
        .where((i) => i.contentType.toLowerCase() == 'video')
        .length;
    int docs = week.content
        .where(
          (i) =>
              i.contentType.toLowerCase() == 'document' ||
              i.contentType.toLowerCase() == 'pdf',
        )
        .length;
    int quizzes = week.content
        .where((i) => i.contentType.toLowerCase() == 'assignment')
        .length;

    return Container(
      width: 115,
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: isSelected
              ? Colors.blue.withOpacity(0.6)
              : Colors.grey.withOpacity(0.15),
          width: isSelected ? 1.8 : 1.0,
        ),
        boxShadow: isSelected
            ? [
                BoxShadow(
                  color: Colors.blue.withOpacity(0.05),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ]
            : [],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'WEEK ${week.weekNumber}',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  color: isSelected ? Colors.blue : Colors.grey[500],
                ),
              ),
              Icon(
                Icons.circle,
                size: 8,
                color: week.isPublished ? Colors.grey[300] : Colors.amber,
              ),
            ],
          ),
          Text(
            week.title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: Colors.black,
              height: 1.2,
            ),
          ),
          Text(
            '$videos videos,\n$docs docs, $quizzes quiz',
            style: TextStyle(fontSize: 9, color: Colors.grey[500], height: 1.2),
          ),
        ],
      ),
    );
  }
}
