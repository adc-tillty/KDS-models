import 'order_item.dart';

enum CourseState {
  fired('fired'),
  hold('hold'),
  done('done');

  const CourseState(this.value);
  final String value;

  static CourseState fromString(String value) =>
      CourseState.values.firstWhere((e) => e.value == value);
}

class Course {
  const Course({
    required this.name,
    required this.state,
    required this.items,
  });

  final String name;
  final CourseState state;
  final List<OrderItem> items;

  Course copyWith({
    String? name,
    CourseState? state,
    List<OrderItem>? items,
  }) {
    return Course(
      name: name ?? this.name,
      state: state ?? this.state,
      items: items ?? this.items,
    );
  }
}
