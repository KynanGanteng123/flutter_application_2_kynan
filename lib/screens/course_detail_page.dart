import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/course.dart';
import '../providers/course_provider.dart';

class CourseDetailPage extends StatelessWidget {
  final Course course;

  const CourseDetailPage({super.key, required this.course});

  @override
  Widget build(BuildContext context) {
    final isFav = context.watch<CourseProvider>().isFavorite(course.code);

    return Scaffold(
      appBar: AppBar(
        title: Text(course.title),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: Icon(isFav ? Icons.favorite : Icons.favorite_border),
            onPressed: () =>
                context.read<CourseProvider>().toggleFavorite(course.code),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Card(
          elevation: 2,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  course.title,
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.indigo),
                ),
                const SizedBox(height: 12),
                Text('Kode Mata Kuliah : ${course.code}', style: const TextStyle(fontSize: 15)),
                const SizedBox(height: 6),
                Text('Bobot SKS        : ${course.credits} SKS', style: const TextStyle(fontSize: 15)),
                const SizedBox(height: 6),
                Text('Kategori         : ${course.category}', style: const TextStyle(fontSize: 15)),
                const SizedBox(height: 6),
                Text('Status           : ${course.status}', style: const TextStyle(fontSize: 15)),
                const Divider(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      isFav ? 'Status: Favorit' : 'Status: Bukan Favorit',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: isFav ? Colors.red : Colors.grey,
                      ),
                    ),
                    ElevatedButton.icon(
                      onPressed: () =>
                          context.read<CourseProvider>().toggleFavorite(course.code),
                      icon: Icon(isFav ? Icons.favorite : Icons.favorite_border),
                      label: Text(isFav ? 'Hapus Favorit' : 'Tambah Favorit'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
