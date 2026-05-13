class QuestModel {
  final String title;
  final String rank;
  final String reward;
  final String imageUrl;
  final String desc;
  bool isTaken;

  QuestModel({
    required this.title,
    required this.rank,
    required this.reward,
    required this.imageUrl,
    required this.desc,
    this.isTaken = false,
  });
}
