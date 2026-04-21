import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../theme.dart';
import 'dart:math';

class ChatDetailScreen extends StatefulWidget {
  final Map<String, dynamic> chatData;

  const ChatDetailScreen({Key? key, required this.chatData}) : super(key: key);

  @override
  State<ChatDetailScreen> createState() => _ChatDetailScreenState();
}

class _ChatDetailScreenState extends State<ChatDetailScreen> {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  bool _isTyping = false;
  bool _isRecording = false;
  bool _isLoading = true;
  
  List<dynamic> _messages = [];
  List<String> _groupAvatars = [];

  final List<String> _aiResponses = [
    "Oh that's so cool!",
    "Wow, tell me more about that.",
    "I completely agree with you.",
    "Haha that makes sense 😂",
    "Da Nang is beautiful this time of year!",
    "Let me check my schedule and get back to you.",
    "Of course, I can help you with your itinerary.",
    "Sounds like a great plan!",
    "Let's meet at the Dragon Bridge at 8 PM.",
    "I'm looking forward to our trip!",
  ];

  @override
  void initState() {
    super.initState();
    _groupAvatars = [widget.chatData['avatar']?.toString() ?? 'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=200&q=80'];
    _fetchMessages();
  }

  Future<void> _fetchMessages() async {
    try {
      final String baseUrl = kIsWeb ? 'http://localhost:5000' : 'http://10.0.2.2:5000';
      final chatId = widget.chatData['_id'];
      if (chatId == null) return;
      
      final response = await http.get(Uri.parse('$baseUrl/api/chats/$chatId/messages'));
      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        // The ListView is `reverse: true`, so we should reverse the chronological list to show newest at bottom
        setState(() {
          _messages = List<dynamic>.from(data.reversed);
          _isLoading = false;
        });
      } else {
        if (mounted) setState(() => _isLoading = false);
      }
    } catch (e) {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _sendMessage({String? predefinedText}) async {
    final text = predefinedText ?? _controller.text.trim();
    if (text.isEmpty) return;
    
    final tempTime = _formatCurrentTime();
    setState(() {
      _messages.insert(0, {
        'content': text,
        'senderId': '69e735daecc54c26016bb012', // Me
        'time': tempTime,
      });
      _controller.clear();
      _isTyping = false;
    });

    _scrollToBottom();

    // Send to specific API
    try {
      final String baseUrl = kIsWeb ? 'http://localhost:5000' : 'http://10.0.2.2:5000';
      final chatId = widget.chatData['_id'];
      final prefs = await SharedPreferences.getInstance();
      final senderId = prefs.getString('user_id') ?? '69e735daecc54c26016bb012';

      await http.post(
        Uri.parse('$baseUrl/api/chats/$chatId/messages'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'senderId': senderId,
          'content': text,
        })
      );
    } catch (e) {
      debugPrint('Failed to send message: $e');
    }
  }

  void _scrollToBottom() {
    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        0.0,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  String _formatCurrentTime() {
    final now = DateTime.now();
    int hour = now.hour;
    final minute = now.minute.toString().padLeft(2, '0');
    final period = hour >= 12 ? 'PM' : 'AM';
    hour = hour % 12;
    if (hour == 0) hour = 12;
    return '$hour:$minute $period';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Display group avatars
            SizedBox(
              width: _groupAvatars.length == 1 ? 32.0 : (_groupAvatars.length * 20.0 + 12.0),
              height: 32,
              child: Stack(
                children: List.generate(_groupAvatars.length, (index) {
                  return Positioned(
                    left: index * 20.0,
                    child: CircleAvatar(
                      radius: 16,
                      backgroundColor: Colors.white,
                      child: CircleAvatar(
                        radius: 14,
                        backgroundImage: NetworkImage(_groupAvatars[index]),
                      ),
                    ),
                  );
                }),
              ),
            ),
            const SizedBox(width: 8),
            GestureDetector(
              onTap: () async {
                final result = await Navigator.pushNamed(context, '/chat_add_friend');
                if (result != null && result is List<String>) {
                  setState(() {
                    _groupAvatars = [widget.chatData['avatar'] ?? 'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=200&q=80', ...result];
                  });
                }
              },
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: AppTheme.primaryColor),
                ),
                child: const Icon(Icons.add, color: AppTheme.primaryColor, size: 12),
              ),
            ),
          ],
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Text('Jan 28, 2020', style: TextStyle(color: Colors.grey.shade500, fontSize: 12, fontWeight: FontWeight.bold)),
          ),
          
          Expanded(
            child: _isLoading 
              ? const Center(child: CircularProgressIndicator())
              : ListView.builder(
                  controller: _scrollController,
                  reverse: true,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: _messages.length,
                  itemBuilder: (context, index) {
                    final msg = _messages[index];
                    final isMe = msg['senderId'] == '69e735daecc54c26016bb012';
                    
                    String displayTime;
                    if (msg['time'] != null) {
                      displayTime = msg['time']; // from Optimistic UI
                    } else if (msg['timestamp'] != null) {
                      final dateRaw = msg['timestamp'].toString();
                      displayTime = dateRaw.length > 10 ? dateRaw.substring(11, 16) : '';
                    } else {
                      displayTime = '';
                    }

                    // For simplicity, always show time
                    final showTime = index == 0 || (index + 1 < _messages.length && (_messages[index + 1]['senderId'] != msg['senderId']));

                    return _buildMessageBubble(
                      text: msg['content']?.toString() ?? '',
                      isMe: isMe,
                      time: displayTime,
                      avatar: _groupAvatars[0], // simple fallback
                      showTime: showTime,
                      name: widget.chatData['name'] ?? 'Emmy',
                    );
                  },
                ),
          ),
          
          _isRecording ? _buildRecordingUI() : _buildInputUI(),
        ],
      ),
    );
  }

  Widget _buildRecordingUI() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 4, offset: const Offset(0, -2))
        ],
      ),
      child: SafeArea(
        child: Row(
          children: [
            IconButton(
              icon: const Icon(Icons.close, color: Colors.black, size: 28),
              onPressed: () => setState(() => _isRecording = false),
            ),
            const Expanded(
              child: Center(
                child: Text('0:12', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.grey)),
              ),
            ),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 10),
                ]
              ),
              child: const Icon(Icons.mic, color: AppTheme.primaryColor, size: 32),
            ),
            const SizedBox(width: 16),
            Container(
              decoration: const BoxDecoration(
                color: AppTheme.primaryColor,
                shape: BoxShape.circle,
              ),
              child: IconButton(
                icon: const Icon(Icons.send, color: Colors.white, size: 20),
                onPressed: () {
                  setState(() => _isRecording = false);
                  _sendMessage(predefinedText: "🎤 Audio Message (0:12)");
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInputUI() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 4, offset: const Offset(0, -2))
        ],
      ),
      child: SafeArea(
        child: Row(
          children: [
            IconButton(
              icon: const Icon(Icons.mic_none, color: Colors.grey),
              onPressed: () => setState(() => _isRecording = true),
            ),
            IconButton(
              icon: const Icon(Icons.image_outlined, color: Colors.grey),
              onPressed: () {},
            ),
            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: TextField(
                  controller: _controller,
                  onChanged: (val) {
                    setState(() {
                      _isTyping = val.trim().isNotEmpty;
                    });
                  },
                  onSubmitted: (_) => _sendMessage(),
                  decoration: const InputDecoration(
                    hintText: 'Type message',
                    border: InputBorder.none,
                  ),
                ),
              ),
            ),
            if (_isTyping) ...[
              const SizedBox(width: 8),
              Container(
                decoration: const BoxDecoration(
                  color: AppTheme.primaryColor,
                  shape: BoxShape.circle,
                ),
                child: IconButton(
                  icon: const Icon(Icons.send, color: Colors.white, size: 20),
                  onPressed: () => _sendMessage(),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildMessageBubble({required String text, required bool isMe, required String time, required String avatar, required bool showTime, required String name}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!isMe) ...[
            CircleAvatar(
              radius: 16,
              backgroundImage: NetworkImage(avatar),
            ),
            const SizedBox(width: 8),
          ],
          
          Flexible(
            child: Column(
              crossAxisAlignment: isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
              children: [
                if (!isMe && showTime) ...[
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                      const SizedBox(width: 4),
                      Text(time, style: TextStyle(color: Colors.grey.shade400, fontSize: 10)),
                    ],
                  ),
                  const SizedBox(height: 4),
                ],
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(
                    color: isMe ? Colors.white : AppTheme.primaryColor,
                    borderRadius: BorderRadius.only(
                      topLeft: const Radius.circular(16),
                      topRight: const Radius.circular(16),
                      bottomLeft: isMe ? const Radius.circular(16) : const Radius.circular(4),
                      bottomRight: isMe ? const Radius.circular(4) : const Radius.circular(16),
                    ),
                    border: isMe ? Border.all(color: Colors.grey.shade300) : null,
                  ),
                  child: Text(
                    text,
                    style: TextStyle(
                      color: isMe ? Colors.black87 : Colors.white,
                      fontSize: 14,
                    ),
                  ),
                ),
                if (isMe && showTime) ...[
                  const SizedBox(height: 4),
                  Text(time, style: TextStyle(color: Colors.grey.shade400, fontSize: 10)),
                ],
              ],
            ),
          ),
          
          if (!isMe) const SizedBox(width: 40),
          if (isMe) const SizedBox(width: 40), 
        ],
      ),
    );
  }
}
