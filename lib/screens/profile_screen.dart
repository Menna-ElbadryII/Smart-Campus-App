import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/user_profile.dart';
import '../services/auth_service.dart';
import '../services/firestore_service.dart';
import '../widgets/user_avatar.dart';

class ProfileScreen extends StatelessWidget {
  final bool isDarkMode;
  final ValueChanged<bool> onThemeChanged;

  const ProfileScreen({
    super.key,
    required this.isDarkMode,
    required this.onThemeChanged,
  });

  void _showEditDialog(
    BuildContext context,
    FirestoreService firestore,
    UserProfile profile,
  ) {
    final nameCtrl = TextEditingController(text: profile.name);
    final photoCtrl = TextEditingController(text: profile.photoUrl);

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Edit Profile'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameCtrl,
              decoration: const InputDecoration(labelText: 'Name'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: photoCtrl,
              decoration: const InputDecoration(labelText: 'Photo URL'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () async {
              if (nameCtrl.text.trim().isEmpty) return;
              await firestore.updateUserProfile(
                uid: profile.uid,
                name: nameCtrl.text,
                photoUrl: photoCtrl.text,
              );
              if (ctx.mounted) Navigator.pop(ctx);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      return const Scaffold(body: Center(child: Text('Not signed in')));
    }

    final firestore = FirestoreService();
    final auth = AuthService();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Profile'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Logout',
            onPressed: () => auth.signOut(),
          ),
        ],
      ),
      body: StreamBuilder<UserProfile?>(
        stream: firestore.streamUserProfile(user.uid),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final profile = snapshot.data ??
              UserProfile(
                uid: user.uid,
                name: user.displayName ?? 'Student',
                email: user.email ?? '',
                photoUrl: '',
                createdAt: DateTime.now(),
              );

          return ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Center(
                child: UserAvatar(
                  name: profile.name,
                  photoUrl: profile.photoUrl,
                  radius: 44,
                ),
              ),
              const SizedBox(height: 14),
              Center(
                child: Text(
                  profile.name,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
              ),
              Center(
                child: Text(
                  profile.email,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
              const SizedBox(height: 16),
              FilledButton.tonalIcon(
                onPressed: () => _showEditDialog(context, firestore, profile),
                icon: const Icon(Icons.edit),
                label: const Text('Edit Name & Photo URL'),
              ),
              const SizedBox(height: 24),
              SwitchListTile(
                title: const Text('Dark Mode (SharedPreferences)'),
                subtitle: const Text('Persists across app restarts'),
                value: isDarkMode,
                onChanged: onThemeChanged,
              ),
            ],
          );
        },
      ),
    );
  }
}