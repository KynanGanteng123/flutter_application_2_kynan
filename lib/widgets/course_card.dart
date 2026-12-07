import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/course.dart';
import '../providers/course_provider.dart';

class CourseCard extends StatelessWidget {
  final Course course;
  final VoidCallback? onTap;

  const CourseCard({
    super.key,
    required this.course,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final IconData statusIcon;
    final Color statusColor;
    if (course.status == 'done') {
      statusIcon = Icons.check_circle;
      statusColor = Colors.green;
    } else if (course.status == 'active') {
      statusIcon = Icons.sync;
      statusColor = Colors.blue;
    } else {
      statusIcon = Icons.schedule;
      statusColor = Colors.orange;
    }

    return Card(
      elevation: 1,
      margin: const EdgeInsets.symmetric(vertical: 5),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        onTap: onTap,
        leading: Icon(statusIcon, color: statusColor),
        title: Text(
          course.title,
          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
        ),
        subtitle: Text(
          '${course.code} • ${course.credits} SKS • ${course.status}',
          style: const TextStyle(fontSize: 12),
        ),
        trailing: Consumer<CourseProvider>(
          builder: (context, provider, _) {
            final isFav = provider.isFavorite(course.code);
            return IconButton(
              icon: Icon(
                isFav ? Icons.favorite : Icons.favorite_border,
                color: isFav ? Colors.red : Colors.grey,
              ),
              onPressed: () =>
                  context.read<CourseProvider>().toggleFavorite(course.code),
            );
          },
        ),
      ),
    );
  }
}
