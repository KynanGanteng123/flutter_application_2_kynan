// Model Course — Mahasiswa: Komang Kynan Tristan Amandio (2415051040)
class Course {
  final int? id;
  final String code;
  final String title;
  final int credits;
  final String status;
  final String category;

  const Course({
    this.id,
    required this.code,
    required this.title,
    required this.credits,
    this.status = 'planned',
    this.category = 'General',
  });

  factory Course.fromJson(Map<String, dynamic> json) {
    return Course(
      id: json['id'] as int?,
      code: (json['code'] as String?) ?? 'API-${json['id'] ?? 0}',
      title: (json['title'] as String?) ?? 'Tanpa judul',
      credits: (json['credits'] as int?) ?? (json['userId'] as int?) ?? 2,
      status: (json['status'] as String?) ?? 'planned',
      category: (json['category'] as String?) ?? 'General',
    );
  }

  Map<String, dynamic> toJson() => {
        'code': code,
        'title': title,
        'credits': credits,
        'status': status,
      };
}
