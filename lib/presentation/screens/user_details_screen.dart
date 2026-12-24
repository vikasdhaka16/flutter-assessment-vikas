import 'package:flutter/material.dart';

import '../../data/models/user_model.dart';

class UserDetailsScreen extends StatelessWidget {
  final UserModel user;
  const UserDetailsScreen({super.key, required this.user});

  Widget buildDetail(String title, String value, IconData icon) {
    return Card(
      elevation: 2,
      surfaceTintColor: Colors.transparent,
      color: Colors.white,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        leading: Icon(icon),
        title: Text(
          title,
          style: const TextStyle(fontSize: 13, color: Colors.grey),
        ),
        subtitle: Text(
          value,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('User Details')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            CircleAvatar(
              radius: 45,
              child: Text(
                user.name[0].toUpperCase(),
                style: const TextStyle(fontSize: 30),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              user.name,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            buildDetail('Username', user.username, Icons.person),
            buildDetail('Email', user.email, Icons.email),
            buildDetail('Phone', user.phone, Icons.phone),
            buildDetail('Website', user.website, Icons.language),
            buildDetail('Company', user.company.name, Icons.business),
            buildDetail(
              'Address',
              '${user.address.street}, ${user.address.suite}, '
                  '${user.address.city}, ${user.address.zipcode}',
              Icons.location_on,
            ),
          ],
        ),
      ),
    );
  }
}
