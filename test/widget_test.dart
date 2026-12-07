import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:flutter_application_2_kynan/main.dart';
import 'package:flutter_application_2_kynan/providers/course_provider.dart';
import 'package:flutter_application_2_kynan/repositories/course_repository.dart';
import 'package:flutter_application_2_kynan/services/course_api_service.dart';

void main() {
  testWidgets('Course Data Manager renders identity and navigation', (WidgetTester tester) async {
    final repo = CourseRepository(CourseApiService(apiUrl));
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => CourseProvider(repo),
        child: const MyApp(),
      ),
    );
    await tester.pump();

    expect(find.text('Course Data Manager'), findsOneWidget);
    expect(find.textContaining('2415051040'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Courses'), findsOneWidget);
    expect(find.text('Favorites'), findsOneWidget);
  });
}
