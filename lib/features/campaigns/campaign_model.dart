class Campaign {
  final String id;
  final String title;
  final String imageUrl;
  final String dateRange;
  final String reward;
  final String status; // 신청, 진행중, 완료

  Campaign({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.dateRange,
    required this.reward,
    required this.status,
  });
}