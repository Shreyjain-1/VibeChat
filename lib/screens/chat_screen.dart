import 'package:chat_app/widget/chat_messsage.dart';
import 'package:chat_app/widget/new_message.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ChatScreen extends StatefulWidget{
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {

  void setupFirebaseMessaging() async {
    final fcm = FirebaseMessaging.instance;
    await fcm.requestPermission();
    //final token = await fcm.getToken();
    fcm.subscribeToTopic('chat');
  }
  @override
  void initState() {
    super.initState();
    setupFirebaseMessaging();

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Chat Screen'),
        actions: [
          IconButton(icon:Icon(Icons.logout) ,onPressed: () {
            FirebaseAuth.instance.signOut();
            
          },)
        ],
      ),
      body: Column(
        children: [
          Expanded(child: ChatMesssage()),
          NewMessage(),
        ],
      ),
    );
  }
}