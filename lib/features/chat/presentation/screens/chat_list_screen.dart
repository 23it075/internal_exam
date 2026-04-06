import 'package:flutter/material.dart';

class ChatListScreen extends StatelessWidget {
  const ChatListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Chats', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: ListView.separated(
        itemCount: 5,
        separatorBuilder: (context, index) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final names = ['John Doe', 'Jane Smith', 'Mike Wilson', 'Sarah Parker', 'Alex Brown'];
          final messages = ['Is the price negotiable?', 'When can we meet?', 'I like the item!', 'Is it still available?', 'Check your mail please.'];
          
          return ListTile(
            leading: CircleAvatar(
              backgroundColor: Theme.of(context).primaryColor.withAlpha(25),
              child: Text(names[index][0], style: TextStyle(color: Theme.of(context).primaryColor)),
            ),
            title: Text(names[index], style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text(messages[index], maxLines: 1, overflow: TextOverflow.ellipsis),
            trailing: const Text('12:30 PM', style: TextStyle(fontSize: 12, color: Colors.grey)),
            onTap: () {},
          );
        },
      ),
    );
  }
}
