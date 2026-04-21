import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../theme.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  Map<String, dynamic>? _user;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchProfile();
  }

  Future<void> _fetchProfile() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final userId = prefs.getString('user_id') ?? '69e735daecc54c26016bb012';

      final String baseUrl = kIsWeb ? 'http://localhost:5000' : 'http://10.0.2.2:5000';
      final response = await http.get(Uri.parse('$baseUrl/api/users/$userId'));
      
      if (response.statusCode == 200) {
        setState(() {
          _user = json.decode(response.body);
          _isLoading = false;
        });
      } else {
        if (mounted) setState(() => _isLoading = false);
      }
    } catch (e) {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    if (!mounted) return;
    Navigator.pushReplacementNamed(context, '/signin');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                // Header Image
                Container(
                  height: 200,
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: NetworkImage('https://images.unsplash.com/photo-1540541338287-41700207dee6?w=800&q=80'), // Sunset/mountain
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                // Settings Icon
                Positioned(
                  top: 50,
                  right: 16,
                  child: IconButton(
                    icon: const Icon(Icons.settings, color: Colors.white),
                    onPressed: () {
                      Navigator.pushNamed(context, '/settings');
                    },
                  ),
                ),
                // Avatar
                Positioned(
                  bottom: -40,
                  left: 24,
                  child: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 4),
                      boxShadow: [
                        BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 8, offset: const Offset(0, 4)),
                      ]
                    ),
                    child: CircleAvatar(
                      radius: 40,
                      backgroundImage: NetworkImage(_user?['avatar']?.toString() ?? 'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=200&q=80'),
                    ),
                  ),
                ),
              ],
            ),
          ),
          
          SliverToBoxAdapter(
            child: _isLoading 
              ? const Padding(padding: EdgeInsets.all(50), child: Center(child: CircularProgressIndicator()))
              : Padding(
              padding: const EdgeInsets.only(top: 50, left: 24, right: 24, bottom: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(_user?['name']?.toString() ?? 'Yoo Jin', style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                          const SizedBox(height: 4),
                          Text(_user?['email']?.toString() ?? 'yoojin@gmail.com', style: const TextStyle(color: Colors.grey, fontSize: 14)),
                        ],
                      ),
                      IconButton(
                        icon: const Icon(Icons.logout, color: Colors.redAccent),
                        onPressed: _logout,
                        tooltip: 'Logout',
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),
                  
                  // My Photos Section
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('My Photos', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      IconButton(
                        icon: const Icon(Icons.chevron_right, color: Colors.grey),
                        onPressed: () {
                           Navigator.pushNamed(context, '/my_photos');
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  // Photos Collage
                  Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: _buildPhoto('https://images.unsplash.com/photo-1522204523234-8729aa6e3d5f?w=400&q=80', 120),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: _buildPhoto('https://images.unsplash.com/photo-1555921015-5532091f6026?w=400&q=80', 120),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: _buildPhoto('https://images.unsplash.com/photo-1518548419970-58e3b4079ab2?w=600&q=80', 120),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            flex: 1,
                            child: _buildPhoto('https://images.unsplash.com/photo-1539571696357-5a69c17a67c6?w=400&q=80', 120), // Generic square
                          ),
                        ],
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 32),
                  
                  // My Journeys Section
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('My Journeys', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      IconButton(
                        icon: const Icon(Icons.chevron_right, color: Colors.grey),
                        onPressed: () {
                           Navigator.pushNamed(context, '/my_journeys_profile');
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  _buildJourneyCard(
                    title: 'A memory in Danang',
                    location: 'Danang, Vietnam',
                    date: 'Jan 20, 2020',
                    likes: 234,
                    images: [
                      'https://images.unsplash.com/photo-1559592413-7cec4d0cae2b?w=400&q=80',
                      'https://images.unsplash.com/photo-1522204523234-8729aa6e3d5f?w=400&q=80',
                      'https://images.unsplash.com/photo-1540541338287-41700207dee6?w=400&q=80'
                    ],
                  ),
                  const SizedBox(height: 16),
                  _buildJourneyCard(
                    title: 'Sapa in spring',
                    location: 'Sapa, Vietnam',
                    date: 'Jan 20, 2020',
                    likes: 234,
                    images: [
                      'https://images.unsplash.com/photo-1555921015-5532091f6026?w=400&q=80',
                      'https://images.unsplash.com/photo-1531427186611-ecfd6d936c79?w=400&q=80',
                      'https://images.unsplash.com/photo-1471506480208-91b3a4cc78be?w=400&q=80'
                    ],
                  ),
                ],
              ),
            ),
          )
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 4, // Profile tab
        selectedItemColor: AppTheme.primaryColor,
        unselectedItemColor: AppTheme.textLight,
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          if (index == 0) {
            Navigator.pushReplacementNamed(context, '/explore');
          } else if (index == 1) {
            Navigator.pushReplacementNamed(context, '/my_trips');
          } else if (index == 2) {
            Navigator.pushReplacementNamed(context, '/chat_list');
          } else if (index == 3) {
            Navigator.pushReplacementNamed(context, '/notifications');
          }
        },
        items: [
          const BottomNavigationBarItem(icon: Icon(Icons.explore), label: 'Explore'),
          const BottomNavigationBarItem(icon: Icon(Icons.location_on), label: 'My Trips'),
          const BottomNavigationBarItem(icon: Icon(Icons.chat_bubble_outline), label: 'Chat'),
          BottomNavigationBarItem(
            icon: Stack(
              children: [
                const Icon(Icons.notifications_none),
                Positioned(
                  right: 0,
                  top: 0,
                  child: Container(
                    padding: const EdgeInsets.all(2),
                    decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(6)),
                    constraints: const BoxConstraints(minWidth: 12, minHeight: 12),
                    child: const Text('2', style: TextStyle(color: Colors.white, fontSize: 8, fontWeight: FontWeight.bold), textAlign: TextAlign.center),
                  ),
                ),
              ],
            ), 
            label: 'Notifications'
          ),
          const BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'), // Active Icon
        ],
      ),
    );
  }

  Widget _buildPhoto(String url, double height) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(12),
        image: DecorationImage(
          image: NetworkImage(url),
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  Widget _buildJourneyCard({
    required String title,
    required String location,
    required String date,
    required int likes,
    required List<String> images,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 5)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Collage
          SizedBox(
            height: 180,
            child: Row(
              children: [
                Expanded(
                  flex: 2,
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.only(topLeft: Radius.circular(16)),
                      image: DecorationImage(
                        image: NetworkImage(images[0]),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 2),
                Expanded(
                  flex: 1,
                  child: Column(
                    children: [
                      Expanded(
                         child: Container(
                          decoration: BoxDecoration(
                            borderRadius: const BorderRadius.only(topRight: Radius.circular(16)),
                            image: DecorationImage(
                              image: NetworkImage(images[1]),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 2),
                      Expanded(
                         child: Container(
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: NetworkImage(images[2]),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(Icons.location_on, color: AppTheme.primaryColor, size: 14),
                          const SizedBox(width: 4),
                          Expanded(child: Text(location, style: const TextStyle(color: AppTheme.primaryColor, fontSize: 12))),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(date, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    const Icon(Icons.more_horiz, color: Colors.grey),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        const Icon(Icons.favorite_border, color: AppTheme.primaryColor, size: 16),
                        const SizedBox(width: 4),
                        Text('$likes Likes', style: const TextStyle(color: Colors.grey, fontSize: 12)),
                      ],
                    ),
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
