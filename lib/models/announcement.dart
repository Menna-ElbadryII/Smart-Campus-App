class Announcement {
  final String id;
  final String title;
  final String body;
  final int timestamp;

  Announcement({
    required this.id,
    required this.title,
    required this.body,
    required this.timestamp,
  });

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'body': body,
      'timestamp': timestamp,
    };
  }

  factory Announcement.fromMap(String id, Map<dynamic, dynamic> map) {
    final rawTitle = map['title'] ?? map['heading'] ?? map['name'] ?? '';
    final rawBody = map['body'] ??
        map['description'] ??
        map['content'] ??
        map['message'] ??
        '';
    final rawTimestamp =
        map['timestamp'] ?? map['createdAt'] ?? map['time'] ?? 0;

    int parsedTimestamp = 0;
    if (rawTimestamp is int) {
      parsedTimestamp = rawTimestamp;
    } else if (rawTimestamp is double) {
      parsedTimestamp = rawTimestamp.toInt();
    } else {
      parsedTimestamp = int.tryParse(rawTimestamp.toString().trim()) ?? 0;
    }

    return Announcement(
      id: id,
      title: rawTitle.toString().trim(),
      body: rawBody.toString().trim(),
      timestamp: parsedTimestamp,
    );
  }
}