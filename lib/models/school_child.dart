import 'package:uuid/uuid.dart';

class SchoolChild {
  const SchoolChild({
    required this.id,
    required this.name,
  });

  final UuidValue id;
  final String name;
}
