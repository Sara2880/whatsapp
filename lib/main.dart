import 'package:material_ui/material_ui.dart';
void main() => runApp(const MyApp());

const white = Color(0xFFFFFFFF);
const green = Color(0xFF168C4B);
const black = Color(0xFF181818);
const gray = Color(0xFF232D36);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ChatScreen(),
    );
  }
}

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: black,
      appBar: AppBar(
        backgroundColor: black,
        titleSpacing: 0,
        leading: const Icon(Icons.arrow_back_ios, color: white),
        title: const Row(
          children: [
            CircleAvatar(radius: 18, child: Icon(Icons.person)),
            SizedBox(width: 10),
            Text(
              'John Safwat',
              style: TextStyle(
                  color: green, fontWeight: FontWeight.bold, fontSize: 14),
            ),
          ],
        ),
        actions: const [
          Icon(Icons.call, color: white),
          SizedBox(width: 16),
          Icon(Icons.videocam, color: white),
          Icon(Icons.more_vert, color: white),
        ],
      ),
      body: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/background.png'),
            repeat: ImageRepeat.repeat,
          ),
        ),
        child: Column(
          children: [
            Expanded(
              child: ListView(
                children: const [
                  MessageBubble(text: 'Hello !', isMe: false),
                  MessageBubble(text: 'Hello !', isMe: true),
                  MessageBubble(
                    text:
                    "Hey! Have you ever thought about how random moments can sometimes turn into the best memories? It's like the universe loves to surprise us when we least expect it!",
                    isMe: false,
                  ),
                ],
              ),
            ),
            const InputBar(),
          ],
        ),
      ),
    );
  }
}

class MessageBubble extends StatelessWidget {
  final String text;
  final bool isMe;
  const MessageBubble({super.key, required this.text, required this.isMe});

  @override
  Widget build(BuildContext context) {
    const r = Radius.circular(16);
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 6),
        padding: const EdgeInsets.all(12),
        constraints: BoxConstraints(
            maxWidth: MediaQuery.of(context).size.width * 0.75),
        decoration: BoxDecoration(
          color: isMe ? gray : green,
          borderRadius: BorderRadius.only(
            topLeft: isMe ? r : Radius.zero,
            topRight: isMe ? Radius.zero : r,
            bottomLeft: r,
            bottomRight: r,
          ),
        ),
        child: Text(text, style: const TextStyle(color: white, fontSize: 16)),
      ),
    );
  }
}

class InputBar extends StatelessWidget {
  const InputBar({super.key});

  @override
  Widget build(BuildContext context) {
    const border = OutlineInputBorder(
      borderRadius: BorderRadius.all(Radius.circular(50)),
      borderSide: BorderSide(color: green, width: 1),
    );
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          const Expanded(
            child: TextField(
              style: TextStyle(color: white),
              decoration: InputDecoration(
                hintText: 'Type a message ...',
                hintStyle: TextStyle(color: white, fontSize: 12),
                prefixIcon: Icon(Icons.camera_alt_outlined, color: white),
                suffixIcon: Icon(Icons.send_outlined, color: white),
                enabledBorder: border,
                focusedBorder: border,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Material(
            color: green,
            elevation: 4,
            shape: const CircleBorder(),
            child: const Padding(
              padding: EdgeInsets.all(14),
              child: Icon(Icons.mic, color: white),
            ),
          ),
        ],
      ),
    );
  }
}