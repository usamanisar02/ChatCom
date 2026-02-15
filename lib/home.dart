import 'package:flutter/material.dart';
import 'chat_screen.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      /// ORANGE APP BAR
      appBar: AppBar(
        backgroundColor: const Color(0xFFFF6F00),
        elevation: 0,
        title: const Text(
          "Hy Usama",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
      ),

      body: Column(
        children: [

          /// ORANGE SEARCH BAR
          Container(
            color: const Color(0xFFFF6F00),
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(25),
              ),
              child: const TextField(
                decoration: InputDecoration(
                  hintText: "Search chats...",
                  prefixIcon: Icon(Icons.search),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(vertical: 14),
                ),
              ),
            ),
          ),

          /// CHAT LIST
          Expanded(
            child: ListView(
              children: [

                ChatTile(name: "Ali"),
                ChatTile(name: "Ahmed"),
                ChatTile(name: "Hassan"),
                ChatTile(name: "Bilal"),
                ChatTile(name: "Zain"),
                ChatTile(name: "Umar"),

              ],
            ),
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFFFFA000),
        onPressed: () {},
        child: const Icon(Icons.message),
      ),
    );
  }
}

class ChatTile extends StatelessWidget {
  final String name;

  const ChatTile({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const CircleAvatar(
        radius: 25,
        backgroundColor: Colors.orange,
        child: Icon(Icons.person, color: Colors.white),
      ),
      title: Text(
        name,
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
      subtitle: const Text("Tap to chat"),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),

      /// NAVIGATION TO CHAT SCREEN
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ChatScreen(userName: name),
          ),
        );
      },
    );
  }
}
