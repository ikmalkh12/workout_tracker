import 'package:hive/hive.dart';
part 'set_detail.g.dart';

@HiveType(typeId: 2)
class SetDetail { 
  @HiveField(0)
  int weight;

  @HiveField(1)
  int reps;

  SetDetail({
    required this.weight,
    required this.reps,
  });
}