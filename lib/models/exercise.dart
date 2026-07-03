import 'package:hive/hive.dart';
import 'set_detail.dart';
part 'exercise.g.dart';

@HiveType(typeId: 0)
class Exercise {
  @HiveField(0)
  String name;

  @HiveField(1)
  List<SetDetail> sets;

  Exercise({
    required this.name,
    required this.sets,
  });
}