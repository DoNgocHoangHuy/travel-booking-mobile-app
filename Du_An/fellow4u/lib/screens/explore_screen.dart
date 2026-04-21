import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import '../theme.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({Key? key}) : super(key: key);

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  List<dynamic> _journeys = [];
  List<dynamic> _guides = [];
  List<dynamic> _experiences = [];
  List<dynamic> _tours = [];
  List<dynamic> _news = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchAllData();
  }

  Future<void> _fetchAllData() async {
    setState(() => _isLoading = true);
    try {
      final String baseUrl = kIsWeb ? 'http://localhost:5000' : 'http://10.0.2.2:5000';
      
      final responses = await Future.wait([
        http.get(Uri.parse('$baseUrl/api/journeys')),
        http.get(Uri.parse('$baseUrl/api/users/role/guide')),
        http.get(Uri.parse('$baseUrl/api/experiences')),
        http.get(Uri.parse('$baseUrl/api/tours/featured')),
        http.get(Uri.parse('$baseUrl/api/blogs')),
      ]);

      if (responses.every((r) => r.statusCode == 200)) {
        setState(() {
          _journeys = List<dynamic>.from(json.decode(responses[0].body) ?? []);
          _guides = List<dynamic>.from(json.decode(responses[1].body) ?? []);
          _experiences = List<dynamic>.from(json.decode(responses[2].body) ?? []);
          _tours = List<dynamic>.from(json.decode(responses[3].body) ?? []);
          _news = List<dynamic>.from(json.decode(responses[4].body) ?? []);
          _isLoading = false;
        });
      } else {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Failed to load some items. Check backend.')));
        setState(() {
          _journeys = []; _guides = []; _experiences = []; _tours = []; _news = [];
          _isLoading = false;
        });
      }
    } catch (e) {
      if (e.toString().contains('Failed to fetch')) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Backend server is down. Ensure Node.js runs on port 5000.')));
      }
      setState(() {
        _journeys = []; _guides = []; _experiences = []; _tours = []; _news = [];
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            backgroundColor: AppTheme.primaryColor,
            expandedHeight: 250,
            floating: false,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: NetworkImage('https://images.unsplash.com/photo-1559592413-7cec4d0cae2b?w=600&q=80'),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.only(top: 60, left: 20, right: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Explore', style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold)),
                          Row(
                            children: const [
                              Icon(Icons.location_on, color: Colors.white, size: 16),
                              SizedBox(width: 4),
                              Text('Da Nang', style: TextStyle(color: Colors.white, fontSize: 14)),
                            ],
                          )
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                           const SizedBox(), // Spacer
                           Row(
                             children: const [
                               Icon(Icons.cloud_queue, color: Colors.white, size: 30),
                               SizedBox(width: 8),
                               Text('26°C', style: TextStyle(color: Colors.white, fontSize: 30, fontWeight: FontWeight.bold)),
                             ]
                           )
                        ],
                      ),
                      const SizedBox(height: 16),
                      GestureDetector(
                        onTap: () {
                          Navigator.pushNamed(context, '/search');
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            children: const [
                              Icon(Icons.search, color: AppTheme.textLight),
                              SizedBox(width: 12),
                              Text('Hi, where do you want to explore?', style: TextStyle(color: AppTheme.textLight, fontSize: 16)),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionTitle('Top Journeys', ''),
                  const SizedBox(height: 10),
                  _buildTopJourneysList(),
                  const SizedBox(height: 30),
                  _buildSectionTitle('Best Guides', 'SEE MORE', onTap: () {
                    Navigator.pushNamed(context, '/guides_more');
                  }),
                  const SizedBox(height: 10),
                  _buildBestGuidesList(context),
                  const SizedBox(height: 30),
                  _buildSectionTitle('Top Experiences', 'SEE MORE'),
                  const SizedBox(height: 10),
                  _buildTopExperiencesList(),
                  const SizedBox(height: 30),
                  _buildSectionTitle('Featured Tours', 'SEE MORE', onTap: () {
                    Navigator.pushNamed(context, '/tours_more');
                  }),
                  const SizedBox(height: 10),
                  _buildFeaturedToursList(),
                  const SizedBox(height: 30),
                  _buildSectionTitle('Travel News', 'SEE MORE'),
                  const SizedBox(height: 10),
                  _buildTravelNewsList(),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        selectedItemColor: AppTheme.primaryColor,
        unselectedItemColor: AppTheme.textLight,
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          if (index == 1) {
            Navigator.pushReplacementNamed(context, '/my_trips');
          } else if (index == 2) {
            Navigator.pushReplacementNamed(context, '/chat_list');
          } else if (index == 3) {
            Navigator.pushReplacementNamed(context, '/notifications');
          } else if (index == 4) {
            Navigator.pushReplacementNamed(context, '/profile');
          }
        },
        items: [
          const BottomNavigationBarItem(icon: Icon(Icons.explore), label: 'Explore'),
          const BottomNavigationBarItem(icon: Icon(Icons.location_on), label: 'My Trips'),
          const BottomNavigationBarItem(icon: Icon(Icons.chat_bubble_outline), label: 'Chat'),
          BottomNavigationBarItem(
            icon: Stack(
              children: [
                Icon(Icons.notifications_none),
                Positioned(
                  right: 0,
                  top: 0,
                  child: Container(
                    padding: EdgeInsets.all(2),
                    decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(6)),
                    constraints: BoxConstraints(minWidth: 12, minHeight: 12),
                    child: Text('2', style: TextStyle(color: Colors.white, fontSize: 8, fontWeight: FontWeight.bold), textAlign: TextAlign.center),
                  ),
                ),
              ],
            ), 
            label: 'Notifications'
          ),
          const BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title, String action, {VoidCallback? onTap}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.textDark)),
        if (action.isNotEmpty)
          GestureDetector(
            onTap: onTap,
            child: Text(action, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppTheme.primaryColor)),
          )
      ],
    );
  }

  Widget _buildTopJourneysList() {
    if (_isLoading) {
      return const SizedBox(
        height: 250,
        child: Center(child: CircularProgressIndicator()),
      );
    }

    if (_journeys.isEmpty) {
      return const SizedBox(
        height: 250,
        child: Center(child: Text('No journeys found. Be the first to create one!')),
      );
    }

    return SizedBox(
      height: 250,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: _journeys.length,
        itemBuilder: (context, index) {
          final journey = _journeys[index];
          return Container(
            width: 250,
            margin: const EdgeInsets.only(right: 16),
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 120,
                  decoration: BoxDecoration(
                    color: Colors.blueGrey,
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                    image: DecorationImage(
                      image: NetworkImage(
                        journey['image_url'] ?? 'https://images.unsplash.com/photo-1555921015-5532091f6026?w=600&q=80'
                      ),
                      fit: BoxFit.cover,
                    ),
                  ),
                  child: Stack(
                    children: [
                      Positioned(
                        top: 10,
                        right: 10,
                        child: GestureDetector(
                          onTap: () {},
                          child: const Icon(Icons.bookmark_border, color: Colors.white),
                        ),
                      ),
                      Positioned(
                        bottom: 10,
                        left: 10,
                        child: Row(
                          children: [
                            const Icon(Icons.star, color: Colors.amber, size: 14),
                            const Icon(Icons.star, color: Colors.amber, size: 14),
                            const Icon(Icons.star, color: Colors.amber, size: 14),
                            const Icon(Icons.star, color: Colors.amber, size: 14),
                            const Icon(Icons.star_half, color: Colors.amber, size: 14),
                            const SizedBox(width: 4),
                            Text('${journey['likes']} likes', style: const TextStyle(color: Colors.white, fontSize: 12)),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(journey['title'] ?? 'Unknown Destination', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14), maxLines: 1, overflow: TextOverflow.ellipsis),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              const Icon(Icons.calendar_today, size: 14, color: AppTheme.textLight),
                              const SizedBox(width: 4),
                              Text(journey['date'] != null ? journey['date'].toString().split('T')[0] : 'Jan 30, 2020', style: const TextStyle(color: AppTheme.textLight, fontSize: 12)),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(Icons.schedule, size: 14, color: AppTheme.textLight),
                          const SizedBox(width: 4),
                          Text(journey['duration'] ?? '3 days', style: const TextStyle(color: AppTheme.textLight, fontSize: 12)),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text('\$${journey['price']?.toString() ?? '400.00'}', style: const TextStyle(color: AppTheme.primaryColor, fontWeight: FontWeight.bold, fontSize: 14)),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildBestGuidesList(BuildContext context) {
    if (_isLoading) return const SizedBox(height: 200, child: Center(child: CircularProgressIndicator()));
    if (_guides.isEmpty) return const SizedBox(height: 200, child: Center(child: Text('No guides found')));
    return SizedBox(
      height: 200,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: _guides.length,
        itemBuilder: (context, index) {
          final guide = _guides[index];
          return GestureDetector(
            onTap: () {
              Navigator.pushNamed(context, '/guide_profile', arguments: guide);
            },
            child: Container(
              width: 140,
              margin: const EdgeInsets.only(right: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 120,
                    decoration: BoxDecoration(
                      color: Colors.teal.shade100,
                      borderRadius: BorderRadius.circular(16),
                      image: DecorationImage(
                        image: NetworkImage(guide['avatar'] ?? 'https://via.placeholder.com/150'),
                        fit: BoxFit.cover,
                      ),
                    ),
                    child: Stack(
                      children: [
                        Positioned(
                          bottom: 8,
                          left: 8,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: const [
                                  Icon(Icons.star, color: Colors.amber, size: 12),
                                  Icon(Icons.star, color: Colors.amber, size: 12),
                                  Icon(Icons.star, color: Colors.amber, size: 12),
                                  Icon(Icons.star, color: Colors.amber, size: 12),
                                  Icon(Icons.star_half, color: Colors.amber, size: 12),
                                ],
                              ),
                              const Text('127 Reviews', style: TextStyle(color: Colors.white, fontSize: 10)),
                            ],
                          )
                        )
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(guide['name'] ?? '', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14), maxLines: 1, overflow: TextOverflow.ellipsis),
                  Row(
                    children: [
                      const Icon(Icons.location_on, color: AppTheme.primaryColor, size: 14),
                      Expanded(child: Text(guide['location'] ?? '', style: const TextStyle(color: AppTheme.primaryColor, fontSize: 12), maxLines: 1, overflow: TextOverflow.ellipsis)),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildTopExperiencesList() {
    if (_isLoading) return const SizedBox(height: 250, child: Center(child: CircularProgressIndicator()));
    if (_experiences.isEmpty) return const SizedBox(height: 250, child: Center(child: Text('No experiences found')));
    return SizedBox(
      height: 250,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: _experiences.length,
        itemBuilder: (context, index) {
          final exp = _experiences[index];
          final guide = exp['guide_id'] != null ? exp['guide_id'] : {'name': 'Unknown', 'avatar': 'https://via.placeholder.com/50'};
          return Container(
            width: 150,
            margin: const EdgeInsets.only(right: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
               children: [
                 Container(
                   height: 180,
                   decoration: BoxDecoration(
                     color: Colors.amber.shade100,
                     borderRadius: BorderRadius.circular(16),
                     image: DecorationImage(
                        image: NetworkImage(exp['image_url'] ?? ''),
                       fit: BoxFit.cover,
                     ),
                   ),
                   child: Stack(
                     children: [
                       Positioned(
                         bottom: 12,
                         left: 12,
                         child: Column(
                           crossAxisAlignment: CrossAxisAlignment.start,
                           children: [
                             Container(
                               padding: const EdgeInsets.all(2),
                               decoration: const BoxDecoration(shape: BoxShape.circle, color: AppTheme.primaryColor),
                               child: CircleAvatar(
                                 radius: 20,
                                 backgroundImage: NetworkImage(guide['avatar'] ?? 'https://via.placeholder.com/150'),
                               ),
                             ),
                             const SizedBox(height: 4),
                             Container(
                               padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                               decoration: BoxDecoration(color: AppTheme.primaryColor, borderRadius: BorderRadius.circular(12)),
                               child: Text(guide['name'] ?? '', style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                             ),
                           ],
                         ),
                       )
                     ],
                   ),
                 ),
                 const SizedBox(height: 8),
                 Text(exp['title'] ?? '', maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                 const SizedBox(height: 4),
                 Row(
                   children: [
                     const Icon(Icons.location_on, color: AppTheme.primaryColor, size: 14),
                     Expanded(child: Text(exp['location'] ?? '', style: const TextStyle(color: AppTheme.primaryColor, fontSize: 12), maxLines: 1, overflow: TextOverflow.ellipsis)),
                   ],
                 )
               ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildFeaturedToursList() {
    if (_isLoading) return const Center(child: CircularProgressIndicator());
    if (_tours.isEmpty) return const Center(child: Text('No tours found'));
    return ListView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: _tours.length,
      itemBuilder: (context, index) {
        final tour = _tours[index];
        return GestureDetector(
          onTap: () {
            Navigator.pushNamed(context, '/tour_detail', arguments: tour);
          },
          child: Container(
            height: 300,
            margin: const EdgeInsets.only(bottom: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 10, offset: const Offset(0, 5)),
              ],
            ),
            child: Column(
              children: [
                Container(
                  height: 180,
                  decoration: BoxDecoration(
                    color: Colors.deepPurple,
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                    image: DecorationImage(image: NetworkImage(tour['image_url'] ?? ''), fit: BoxFit.cover),
                  ),
                  child: Stack(
                    children: [
                      Positioned(
                        top: 10,
                        right: 10,
                        child: GestureDetector(onTap: () {}, child: const Icon(Icons.bookmark_border, color: Colors.white)),
                      ),
                      Positioned(
                        bottom: 10,
                        left: 10,
                        child: Row(
                          children: [
                            const Icon(Icons.star, color: Colors.amber, size: 14),
                            const Icon(Icons.star, color: Colors.amber, size: 14),
                            const Icon(Icons.star, color: Colors.amber, size: 14),
                            const Icon(Icons.star, color: Colors.amber, size: 14),
                            const Icon(Icons.star_half, color: Colors.amber, size: 14),
                            const SizedBox(width: 4),
                            Text('${tour['likes'] ?? 0} likes', style: const TextStyle(color: Colors.white, fontSize: 12)),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(child: Text(tour['title'] ?? '', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16), maxLines: 1, overflow: TextOverflow.ellipsis)),
                          GestureDetector(onTap: () {}, child: Icon(Icons.favorite_border, color: Colors.teal, size: 20)),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          const Icon(Icons.calendar_today, size: 14, color: AppTheme.textLight),
                          const SizedBox(width: 4),
                          Text(tour['date'] ?? '', style: const TextStyle(color: AppTheme.textLight, fontSize: 12)),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              const Icon(Icons.schedule, size: 14, color: AppTheme.textLight),
                              const SizedBox(width: 4),
                              Text(tour['duration'] ?? '', style: const TextStyle(color: AppTheme.textLight, fontSize: 12)),
                            ],
                          ),
                          Text('\$${tour['price'] ?? 0}', style: const TextStyle(color: AppTheme.primaryColor, fontWeight: FontWeight.bold, fontSize: 16)),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildTravelNewsList() {
    if (_isLoading) return const Center(child: CircularProgressIndicator());
    if (_news.isEmpty) return const Center(child: Text('No news found'));
    return ListView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: _news.length,
      itemBuilder: (context, index) {
        final article = _news[index];
        return GestureDetector(
          onTap: () => Navigator.pushNamed(context, '/blog_detail', arguments: article),
          child: Container(
            margin: const EdgeInsets.only(bottom: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(article['title'] ?? '', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 4),
                Text(article['date'] ?? '', style: const TextStyle(color: AppTheme.textLight, fontSize: 12)),
                const SizedBox(height: 12),
                Container(
                  height: 160,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    image: DecorationImage(image: NetworkImage(article['image_url'] ?? ''), fit: BoxFit.cover),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
