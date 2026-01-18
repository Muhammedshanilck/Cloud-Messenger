import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class HomeScreen
    extends
        StatelessWidget {
  const HomeScreen({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text(
          'Cloud Messenger',
        ),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.pushNamed(
                context,
                '/notifications',
              );
            },
            icon: Icon(
              CupertinoIcons.app_badge,
            ),
          ),
        ],
        backgroundColor: Theme.of(
          context,
        ).colorScheme.inversePrimary,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Notifications that matter.',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Text(
              'Welcome to',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Image(
              image: AssetImage(
                'assets/images/cmlogo.png',
              ),
              width: 200,
              height: 200,
              fit: BoxFit.contain,
            ),
            const SizedBox(
              height: 30,
            ),

            const Text(
              'Every notification, safely stored ☁️',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),

            const SizedBox(
              height: 16,
            ),
            OutlinedButton.icon(
              onPressed: () {
                Navigator.pushNamed(
                  context,
                  '/test-notification',
                );
              },
              icon: const Icon(
                CupertinoIcons.paperplane,
              ),
              label: const Text(
                'Send Notification',
              ),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 30,
                  vertical: 15,
                ),
                textStyle: const TextStyle(
                  fontSize: 18,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
