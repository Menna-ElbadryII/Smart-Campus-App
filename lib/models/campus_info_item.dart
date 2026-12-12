class CampusInfoItem {
  final int id;
  final String title;
  final String body;

  const CampusInfoItem({
    required this.id,
    required this.title,
    required this.body,
  });

  factory CampusInfoItem.fromHolidayJson(
    Map<String, dynamic> json, {
    required int index,
  }) {
    final date = (json['date'] ?? '').toString();
    final localName = (json['localName'] ?? '').toString();
    final name = (json['name'] ?? '').toString();

    final resolvedTitle = localName.isNotEmpty
        ? localName
        : (name.isNotEmpty ? name : 'Public Holiday');

    final resolvedBody = name.isNotEmpty && name != localName
        ? 'Date: $date • $name'
        : 'Date: $date';

    return CampusInfoItem(
      id: index + 1,
      title: resolvedTitle,
      body: resolvedBody,
    );
  }
}