import 'package:flutter/material.dart';
import '../theme.dart';

class ChatAddFriendScreen extends StatefulWidget {
  const ChatAddFriendScreen({Key? key}) : super(key: key);

  @override
  State<ChatAddFriendScreen> createState() => _ChatAddFriendScreenState();
}

class _ChatAddFriendScreenState extends State<ChatAddFriendScreen> {
  final List<Map<String, dynamic>> _friends = [
    {'name': 'Pena Valdez', 'avatar': 'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=200&q=80'},
    {'name': 'Gil Hajoon', 'avatar': 'https://images.unsplash.com/photo-1531427186611-ecfd6d936c79?w=200&q=80'},
    {'name': 'Fitzgerald', 'avatar': 'https://images.unsplash.com/photo-1539571696357-5a69c17a67c6?w=200&q=80'},
    {'name': 'KerriBarber', 'avatar': 'https://images.unsplash.com/photo-1517841905240-472988babdf9?w=200&q=80'},
    {'name': 'WhiteCastaneda', 'avatar': 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=200&q=80'},
  ];

  final List<String> _selectedAvatars = [];

  void _toggleFriend(String avatar) {
    setState(() {
      if (_selectedAvatars.contains(avatar)) {
        _selectedAvatars.remove(avatar);
      } else {
        _selectedAvatars.add(avatar);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Add Friends', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        centerTitle: true,
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context, _selectedAvatars);
            },
            child: const Text('DONE', style: TextStyle(color: AppTheme.primaryColor, fontWeight: FontWeight.bold)),
          )
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Search Box
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(24),
              ),
              child: const TextField(
                decoration: InputDecoration(
                  hintText: 'Search Friend',
                  prefixIcon: Icon(Icons.search, color: Colors.grey),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(vertical: 14),
                ),
              ),
            ),
          ),
          
          // Horizontal Selected Friends List
          if (_selectedAvatars.isNotEmpty) ...[
            const SizedBox(height: 16),
            SizedBox(
              height: 60,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 24),
                itemCount: _selectedAvatars.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 12),
                    child: Stack(
                      children: [
                        CircleAvatar(
                          radius: 24,
                          backgroundImage: NetworkImage(_selectedAvatars[index]),
                        ),
                        Positioned(
                          right: -2,
                          top: -2,
                          child: GestureDetector(
                            onTap: () => _toggleFriend(_selectedAvatars[index]),
                            child: Container(
                              padding: const EdgeInsets.all(2),
                              decoration: const BoxDecoration(
                                color: Colors.black,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(Icons.close, color: Colors.white, size: 10),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 8),
            const Divider(),
          ],
          
          // Vertical Friends List
          Expanded(
            child: ListView.builder(
              itemCount: _friends.length,
              itemBuilder: (context, index) {
                final friend = _friends[index];
                final isSelected = _selectedAvatars.contains(friend['avatar']);
                return ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                  leading: CircleAvatar(
                    radius: 24,
                    backgroundImage: NetworkImage(friend['avatar']),
                  ),
                  title: Text(friend['name'], style: const TextStyle(fontWeight: FontWeight.bold)),
                  trailing: GestureDetector(
                    onTap: () => _toggleFriend(friend['avatar']),
                    child: Container(
                      width: 24,
                      height: 24,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: isSelected ? AppTheme.primaryColor : Colors.white,
                        border: Border.all(color: isSelected ? AppTheme.primaryColor : Colors.grey.shade300),
                      ),
                      child: isSelected ? const Icon(Icons.check, color: Colors.white, size: 16) : null,
                    ),
                  ),
                  onTap: () => _toggleFriend(friend['avatar']),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
