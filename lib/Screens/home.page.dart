import 'package:firebase_auth/firebase_auth.dart';

import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key, required this.email});

  static const _profileName = 'ELKHAL ABDESSAMAD';
  final String? email;

  @override
  Widget build(BuildContext context) {
    final profileEmail = email ?? 'Email address unavailable';

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.purple,
        centerTitle: true,
        title: Text(
          "Home Page",
          style: TextStyle(
            color: Colors.white,
            fontSize: 30,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                _profileName,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 8),
              SelectableText(profileEmail, textAlign: TextAlign.center),
            ],
          ),
        ),
      ),

      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.green, Colors.lightBlue],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
              child: SafeArea(
                bottom: false,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CircleAvatar(
                        radius: 34,
                        backgroundImage: AssetImage('images/R.png'),
                      ),
                      Text(
                        _profileName,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        profileEmail,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(color: Colors.white, fontSize: 18),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home, color: Colors.purple),
              title: const Text("CovidTracker"),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            const Divider(height: 15, color: Colors.black),
            ListTile(
              leading: const Icon(
                Icons.chat,
                color: Color.fromARGB(255, 39, 176, 48),
              ),
              title: const Text("Chat"),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            const Divider(height: 15, color: Colors.black),
            ListTile(
              leading: const Icon(
                Icons.account_circle,
                color: Color.fromARGB(255, 105, 39, 176),
              ),
              title: const Text("Profile"),
              onTap: () {
                Navigator.pop(context);
                showDialog<void>(
                  context: context,
                  builder: (dialogContext) => AlertDialog(
                    title: const Text(_profileName),
                    content: SelectableText(profileEmail),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(dialogContext),
                        child: const Text('Close'),
                      ),
                    ],
                  ),
                );
              },
            ),
            const Divider(height: 15, color: Colors.black),
            ListTile(
              leading: const Icon(
                Icons.settings,
                color: Color.fromARGB(255, 39, 130, 176),
              ),
              title: const Text("Settings"),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            const Divider(height: 15, color: Colors.black),
            ListTile(
              leading: const Icon(
                Icons.logout,
                color: Color.fromARGB(255, 191, 19, 19),
              ),
              title: const Text("Logout"),
              onTap: () async {
                Navigator.pop(context);
                try {
                  await FirebaseAuth.instance.signOut();
                } on FirebaseAuthException {
                  if (!context.mounted) return;
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Could not sign out.')),
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
