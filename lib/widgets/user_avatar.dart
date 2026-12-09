import 'package:flutter/material.dart';

class UserAvatar extends StatelessWidget {
  final String name;
  final String photoUrl;
  final double radius;

  const UserAvatar({
    super.key,
    required this.name,
    required this.photoUrl,
    this.radius = 28,
  });

  String _initials(String text) {
    final parts = text.trim().split(RegExp(r'\s+')).where((e) => e.isNotEmpty);
    if (parts.isEmpty) return '?';
    if (parts.length == 1) return parts.first[0].toUpperCase();
    return (parts.first[0] + parts.last[0]).toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final hasUrl = photoUrl.trim().isNotEmpty;
    if (!hasUrl) {
      return _buildFallback(context);
    }

    return ClipOval(
      child: SizedBox(
        width: radius * 2,
        height: radius * 2,
        child: Image.network(
          photoUrl.trim(),
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => _buildFallback(context),
          loadingBuilder: (context, child, progress) {
            if (progress == null) return child;
            return Center(
              child: SizedBox(
                width: radius,
                height: radius,
                child: const CircularProgressIndicator(strokeWidth: 2),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildFallback(BuildContext context) {
    return CircleAvatar(
      radius: radius,
      child: Text(
        _initials(name),
        style: TextStyle(fontSize: radius * 0.65, fontWeight: FontWeight.bold),
      ),
    );
  }
}