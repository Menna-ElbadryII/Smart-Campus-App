class CampusInfoItem {
  final int id;
  final String title;
  final String body;

  CampusInfoItem({
    required this.id,
    required this.title,
    required this.body,
  });

  factory CampusInfoItem.fromJson(Map<String, dynamic> json) {
    return CampusInfoItem(
      id: (json['id'] as int?) ?? 0,
      title: (json['title'] ?? '').toString(),
      body: (json['body'] ?? '').toString(),
    );
  }
}