import 'package:flutter/material.dart';
import 'package:flutter_gemini/flutter_gemini.dart';

class Message {
  final String text;
  final bool isUser;
  final bool isSent;

  Message(this.text, this.isUser, {this.isSent = true});
}

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final _textController = TextEditingController();
  final List<Message> _messages = [];
  bool _isSending = false;
  bool _isInitialized = false;

  @override
  void initState() {
    super.initState();
    _isInitialized = true;
    _messages.insert(
      0,
      Message('Hai Player, kita mulai darimana dulu ?', false),
    );
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  void _sendMessage(String text) async {
    if (text.isEmpty || _isSending) return;

    setState(() {
      _messages.insert(0, Message(text, true));
      _isSending = true;
      _textController.clear();
    });

    final aiMessageIndex = 0;
    _messages.insert(aiMessageIndex, Message('', false, isSent: false));
    String aiResponse = "";

    try {
      await for (var response in Gemini.instance.streamGenerateContent(text)) {
        if (response.output != null) {
          aiResponse += response.output!;
          if (mounted) {
            setState(() {
              _messages[aiMessageIndex] = Message(
                aiResponse,
                false,
                isSent: false,
              );
            });
          }
        }
      }

      if (mounted) {
        setState(() {
          _messages[aiMessageIndex] = Message(aiResponse, false, isSent: true);
          _isSending = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _messages[aiMessageIndex] = Message(
            'Terjadi error saat terhubung ke AI: $e',
            false,
            isSent: true,
          );
          _isSending = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Gemini Chat'),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              reverse: true,
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final message = _messages[index];
                return MessageBubble(message: message);
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _textController,
                    decoration: InputDecoration(
                      hintText: 'Minta Gemini',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20.0),
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 20.0,
                      ),
                    ),
                    onSubmitted: _sendMessage,
                    enabled: _isInitialized && !_isSending,
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  icon: (_isSending || !_isInitialized)
                      ? const SizedBox(
                          width: 24,
                          height: 24,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.send, color: Colors.blueAccent),
                  onPressed: (_isSending || !_isInitialized)
                      ? null
                      : () => _sendMessage(_textController.text),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class MessageBubble extends StatelessWidget {
  final Message message;

  const MessageBubble({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    final alignment = message.isUser
        ? Alignment.centerRight
        : Alignment.centerLeft;
    final color = message.isUser ? Colors.blueAccent : Colors.grey.shade300;
    final textColor = message.isUser ? Colors.white : Colors.black;

    return Container(
      alignment: alignment,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      child: Column(
        crossAxisAlignment: message.isUser
            ? CrossAxisAlignment.end
            : CrossAxisAlignment.start,
        children: [
          Container(
            constraints: BoxConstraints(
              maxWidth: MediaQuery.of(context).size.width * 0.75,
            ),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Text(message.text, style: TextStyle(color: textColor)),
          ),
          if (message.isUser)
            Padding(
              padding: const EdgeInsets.only(top: 4.0),
              child: Icon(
                message.isSent ? Icons.check : Icons.access_time,
                size: 14,
                color: Colors.grey,
              ),
            ),
        ],
      ),
    );
  }
}
