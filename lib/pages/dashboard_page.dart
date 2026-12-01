import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key, required this.user});

  final User user;

  @override
  Widget build(BuildContext context) {
    final lastSignIn = user.metadata.lastSignInTime?.toUtc().toIso8601String() ?? '-';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard User'),
        actions: [
          IconButton(
            tooltip: 'Logout',
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await FirebaseAuth.instance.signOut();
            },
          ),
        ],
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: user.photoURL != null && user.photoURL!.isNotEmpty
                    ? Image.network(
                        user.photoURL!,
                        width: 140,
                        height: 140,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => _defaultAvatar(),
                      )
                    : _defaultAvatar(),
              ),
              const SizedBox(height: 20),
              const Text(
                'Login Berhasil!',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              Card(
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _infoRow('UID', user.uid),
                      const SizedBox(height: 8),
                      _infoRow('Email', user.email ?? '-'),
                      const SizedBox(height: 8),
                      _infoRow(
                        'Nama',
                        (user.displayName != null &&
                                user.displayName!.isNotEmpty)
                            ? user.displayName!
                            : '-',
                      ),
                      const SizedBox(height: 8),
                      _infoRow(
                        'Email Terverifikasi',
                        user.emailVerified ? 'Ya' : 'Tidak',
                      ),
                      const SizedBox(height: 8),
                      _infoRow('Terakhir Login', lastSignIn),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _defaultAvatar() {
    return Container(
      width: 140,
      height: 140,
      color: Colors.blue.shade100,
      child: const Icon(
        Icons.person,
        size: 80,
        color: Colors.blue,
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    return Text(
      '$label: $value',
      style: const TextStyle(fontSize: 14),
    );
  }
}
