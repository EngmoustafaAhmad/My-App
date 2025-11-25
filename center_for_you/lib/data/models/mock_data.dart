
import 'models.dart';

class MockData {
  static final centerInfo = CenterInfo(
    name: 'Center for You',
    location: 'Sohag, Egypt',
    teachersCount: 12,
    highlights: ['Prep', '1st Secondary', '2nd Secondary', '3rd Secondary', 'Languages'],
  );

  static final stages = [
    StageModel(id: 's1', title: 'Prep', subtitle: 'Primary preparation', icon: '🎒'),
    StageModel(id: 's2', title: '1st Sec', subtitle: 'First secondary', icon: '📘'),
    StageModel(id: 's3', title: '2nd Sec', subtitle: 'Second secondary', icon: '🧪'),
    StageModel(id: 's4', title: '3rd Sec', subtitle: 'Third secondary', icon: '📚'),
    StageModel(id: 's5', title: 'Languages', subtitle: 'English & French', icon: '🗣️'),
  ];


  static final posts = [
    Post(id: 'p1', title: 'Exam Schedule Released', content: 'Final exam schedule for 3rd secondary is now available. Check dates and prepare accordingly.', image: null, date: DateTime.now().subtract(const Duration(days: 1))),
    Post(id: 'p2', title: 'New Physics Course', content: 'We added a new Physics course for 2nd secondary with practical labs.', image: null, date: DateTime.now().subtract(const Duration(days: 3))),
    Post(id: 'p3', title: 'Open Registration', content: 'Registration for summer classes is open with 20% discount.', image: null, date: DateTime.now().subtract(const Duration(days: 6))),
  ];
}
