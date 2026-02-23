import 'package:chat_app/widget/message_bubble.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class ChatMesssage extends StatelessWidget {
  const ChatMesssage({super.key});

  @override
  Widget build(BuildContext context) {
    final currentUser = FirebaseAuth.instance.currentUser;
    return StreamBuilder(
      stream: FirebaseFirestore.instance
          .collection('chat')
          .orderBy('createdAt', descending: true)
          .snapshots(),
      builder: (ctx, chatSnapshot) {
        if (chatSnapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator.adaptive());
        }        
        if (chatSnapshot.hasError) {
          return const Center(child: Text('An error occurred'));
        }
        if (!chatSnapshot.hasData || chatSnapshot.data!.docs.isEmpty) {
          return const Center(child: Text('No messages found'));
        }
        final chatLog = chatSnapshot.data!.docs;
        return ListView.builder(
          padding: const EdgeInsets.only(bottom: 40,left: 13,right: 13),
          reverse: true,
          itemCount: chatLog.length,
          itemBuilder: (ctx, index) {
            final messsageData = chatLog[index].data();
            final nextChatMessage = index+1<chatLog.length ? chatLog[index+1].data() : null;

            final currentUserId = messsageData['userId'];
            final nextMessageUserId = nextChatMessage != null ? nextChatMessage['userId'] : null;
            final nextUserSame = nextMessageUserId !=null && nextMessageUserId == currentUserId;
            if(nextUserSame){
              return MessageBubble.next(message: messsageData['text'], isMe: currentUser!.uid == currentUserId );
            }
            else{
              return MessageBubble.first(userImage: messsageData['userImage'], username:messsageData['username'], message: messsageData['text'], isMe: currentUser!.uid==currentUserId)  ;         
            }
          },
        );
      },
    );
  }
}
