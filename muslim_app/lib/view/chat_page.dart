import 'package:flutter/material.dart';
import 'package:muslim_app/viewmodel/chat_viewmodel.dart';
import 'package:provider/provider.dart';

class ChatScreen extends StatelessWidget {
  final TextEditingController _controller = TextEditingController();

  ChatScreen({super.key});
  

  // Helper function agar logika kirim pesan tidak duplikat
  void _sendAction(ChatViewModel viewModel) {
    if (_controller.text.trim().isNotEmpty) {
      viewModel.sendMessage(_controller.text);
      _controller.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<ChatViewModel>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Muslim Ai Chat'),
        backgroundColor: Color(0xFF2FA084),),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(10),
              itemCount: viewModel.messages.length,
              itemBuilder: (context, index) {
                final msg = viewModel.messages[index];
                return Align(
                  alignment: msg.isUser
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.symmetric(vertical: 5),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: msg.isUser
                          ?Color(0xFF6FCF97)
                          : Colors.grey[200],
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Text(msg.text),
                  ),
                );
              },
            ),
          ),

          if (viewModel.isLoading)
            const LinearProgressIndicator(),

          Padding(
            padding: const EdgeInsets.all(8),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    textInputAction: TextInputAction.send,
                    onSubmitted: (_) {
                      _sendAction(viewModel);
                    },
                    decoration: const InputDecoration(
                      contentPadding: EdgeInsets.all(10),
                      hintText: 'Tanya sesuatu...',
                      hintStyle: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20),
                      border:InputBorder.none ),
                    ),
                  ),
                IconButton(
                  icon: const Icon(Icons.send),
                  iconSize: 35,
                  onPressed: () {
                    _sendAction(viewModel);
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}