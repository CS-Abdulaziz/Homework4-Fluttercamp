import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          leading: const Icon(Icons.menu),
          title: const Text(
            'WhatsApp',
            style: TextStyle(
              color: Colors.green,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          actions: const [
            Icon(Icons.search),
            SizedBox(width: 12),
            Icon(Icons.camera_alt),
            SizedBox(width: 12),
            Icon(Icons.more_vert),
          ],
          bottom: const TabBar(
            tabs: [
              Tab(text: 'All'),
              Tab(text: 'People'),
              Tab(text: 'Groups'),
            ],
          ),
        ),

        body: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [

              chatItem(
                name: 'Ahmed',
                message: 'Typing..',
                time: 'Now',
                isTyping: true,
              ),

              chatItem(
                name: 'Flutter Camp',
                message: 'Alawashez: The homework file is available on discord',
                time: 'Today',
              ),

              chatItem(
                name: 'Ahmed',
                message: 'Hello azoz 🖐️',
                time: 'Yesterday',
              ),

              chatItem(
                name: 'Software Engineering - General',
                message: 'Anyone has any idea?',
                time: '01/21/26',
              ),

              chatItem(
                name: 'Database principles - section 173',
                message: 'Did the doctor come today?',
                time: '01/21/26',
              ),

              chatItem(
                name: 'KAUST Academy AI group',
                message:'Ali has left the group...',
                time: '01/19/26',
              ),
            ],
          ),
        ),
      ),
    );
  }
}


Widget chatItem({

  required String name,
  required String message,
  required String time,
  bool isTyping = false,

}) {
  return Container(
    margin: const EdgeInsets.only(bottom: 16),
    child: Row(
      children: [
        // Avatar
        Container(
          width: 50,
          height: 50,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.grey,
          ),
        ),

        const SizedBox(width: 12),

        // Name + Message
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 15,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                message,
                style: TextStyle(
                  color: isTyping ? Colors.green : Colors.grey,
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ),

        // Time
        Text(
          time,
          style: const TextStyle(
            fontSize: 12,
            color: Colors.grey,
          ),
        ),
      ],
    ),
  );
}

