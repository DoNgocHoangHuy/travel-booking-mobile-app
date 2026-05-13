import 'package:flutter/material.dart';
import '../theme.dart';

class MyTripsScreen extends StatefulWidget {
const MyTripsScreen({super.key});

  @override
  State<MyTripsScreen> createState() => _MyTripsScreenState();
}

class _MyTripsScreenState extends State<MyTripsScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<Map<String, dynamic>> _wishlistTours = [
    {'title': 'Melbourne - Sydney', 'price': '\$600.00', 'image': 'https://images.unsplash.com/photo-1583417319070-4a69db38a482?w=800&q=80', 'duration': '3 days', 'date': 'Jan 30, 2020', 'likes': 1247, 'liked': true, 'saved': true},
    {'title': 'Hanoi - Ha Long Bay', 'price': '\$300.00', 'image': 'https://images.unsplash.com/photo-1555921015-5532091f6026?w=800&q=80', 'duration': '3 days', 'date': 'Jan 30, 2020', 'likes': 1247, 'liked': false, 'saved': true},
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      body: Column(
        children: [
          // Header Image with title and search icon
          Container(
            height: 180,
            width: double.infinity,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: NetworkImage('https://images.unsplash.com/photo-1559592413-7cec4d0cae2b?w=800&q=80'), // Dragon Bridge for top header
                fit: BoxFit.cover,
              ),
            ),
            child: Stack(
              children: [
                Container(
                  color: Colors.black.withOpacity(0.2),
                ),
                Positioned(
                  bottom: 20,
                  left: 20,
                  child: const Text(
                    'My Trips',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Positioned(
                  top: 50,
                  right: 20,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      icon: const Icon(Icons.search, color: Colors.white),
                      onPressed: () {},
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Tab Bar
          Container(
            color: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: TabBar(
              controller: _tabController,
              isScrollable: true,
              labelColor: Colors.white,
              unselectedLabelColor: Colors.grey,
              indicator: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: AppTheme.primaryColor,
              ),
              labelPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              indicatorPadding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
              tabs: const [
                Tab(text: 'Current Trips'),
                Tab(text: 'Next Trips'),
                Tab(text: 'Past Trips'),
                Tab(text: 'Wish List'),
              ],
            ),
          ),
          // Tab Views
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildCurrentTrips(),
                _buildNextTrips(),
                _buildPastTrips(),
                _buildWishList(),
              ],
            ),
          ),
        ],
      ),
floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await Navigator.pushNamed(context, '/create_new_trip');
          if (result == true) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Trip added!'), backgroundColor: AppTheme.primaryColor)
            );
          }
        },
        backgroundColor: AppTheme.primaryColor,
        child: const Icon(Icons.add, color: Colors.white),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1, // 'My Trips' is selected
        selectedItemColor: AppTheme.primaryColor,
        unselectedItemColor: AppTheme.textLight,
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          if (index == 0) {
            Navigator.pushReplacementNamed(context, '/explore');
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

  Widget _buildCurrentTrips() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        _buildTripCard(
          image: 'https://images.unsplash.com/photo-1559592413-7cec4d0cae2b?w=600&q=80',
          title: 'Dragon Bridge Trip',
          location: 'Da Nang, Vietnam',
          date: 'Jan 30, 2020',
          time: '13:00 - 15:00',
          guideName: 'Tuan Tran',
          guideAvatar: 'https://images.unsplash.com/photo-1539571696357-5a69c17a67c6?w=200&q=80',
          statusOverlay: 'Mark finished',
          actions: ['Detail'],
        ),
      ],
    );
  }

  Widget _buildNextTrips() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        _buildTripCard(
          image: 'https://images.unsplash.com/photo-1555921015-5532091f6026?w=600&q=80',
          title: 'Ho Guom Trip',
          location: 'Hanoi, Vietnam',
          date: 'Feb 2, 2020',
          time: '8:00 - 10:00',
          guideName: 'Emmy',
          guideAvatar: 'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=200&q=80',
          actions: ['Detail', 'Chat', 'Pay'],
          showOptionsIcon: true,
        ),
        _buildTripCard(
          image: 'https://images.unsplash.com/photo-1583417319070-4a69db38a482?w=600&q=80',
          title: 'Ho Chi Minh Mausoleum',
          location: 'Hanoi, Vietnam',
          date: 'Feb 2, 2020',
          time: '8:00 - 10:00',
          guideName: 'Emmy',
          guideAvatar: 'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=200&q=80',
          statusOverlay: 'Waiting',
          statusOverlayColor: Colors.grey.shade400,
          actions: ['Detail'],
          showOptionsIcon: true,
        ),
        _buildTripCard(
          image: 'https://images.unsplash.com/photo-1555921015-5532091f6026?w=600&q=80',
          title: 'Duc Ba Church',
          location: 'Ho Chi Minh, Vietnam',
          date: 'Feb 2, 2020',
          time: '8:00 - 10:00',
          guideName: 'Waiting for offers',
          guideAvatar: '', // Use multiple avatars overlay later if needed
          isBidding: true,
          statusOverlay: 'Bidding',
          statusOverlayColor: Colors.orange.shade300,
          actions: ['Detail', 'Chat'],
          showOptionsIcon: true,
        ),
      ],
    );
  }

  Widget _buildPastTrips() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        _buildTripCard(
          image: 'https://images.unsplash.com/photo-1555921015-5532091f6026?w=600&q=80',
          title: 'Quoc Tu Giam Temple',
          location: 'Hanoi, Vietnam',
          date: 'Feb 2, 2020',
          time: '8:00 - 10:00',
          guideName: 'Emmy',
          guideAvatar: 'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=200&q=80',
          actions: [],
        ),
        _buildTripCard(
          image: 'https://images.unsplash.com/photo-1583417319070-4a69db38a482?w=600&q=80',
          title: 'Dinh Doc Lap',
          location: 'Ho Chi Minh, Vietnam',
          date: 'Feb 2, 2020',
          time: '8:00 - 10:00',
          guideName: 'Khai Ho',
          guideAvatar: 'https://images.unsplash.com/photo-1531427186611-ecfd6d936c79?w=200&q=80',
          actions: [],
        ),
      ],
    );
  }

  Widget _buildWishList() {
    return ListView.builder(
      padding: const EdgeInsets.all(20),
      itemCount: _wishlistTours.length,
      itemBuilder: (context, index) {
        final tour = _wishlistTours[index];
        return Container(
          margin: const EdgeInsets.only(bottom: 24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 2)),
            ],
          ),
          child: Column(
            children: [
              Container(
                height: 160,
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                  image: DecorationImage(
                    image: NetworkImage(tour['image']),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      top: 10,
                      right: 10,
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            tour['saved'] = !tour['saved'];
                          });
                        },
                        child: Icon(tour['saved'] ? Icons.bookmark : Icons.bookmark_border, color: Colors.white),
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
                          Text('${tour['likes']} likes', style: const TextStyle(color: Colors.white, fontSize: 12)),
                        ],
                      ),
                    ),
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
                        Text(tour['title'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              if (tour['liked']) {
                                tour['likes'] -= 1;
                              } else {
                                tour['likes'] += 1;
                              }
                              tour['liked'] = !tour['liked'];
                            });
                          },
                          child: Icon(tour['liked'] ? Icons.favorite : Icons.favorite_border, color: tour['liked'] ? Colors.teal : AppTheme.primaryColor, size: 20),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(Icons.calendar_today, size: 14, color: AppTheme.textLight),
                        const SizedBox(width: 4),
                        Text(tour['date'], style: const TextStyle(color: AppTheme.textLight, fontSize: 12)),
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
                            Text(tour['duration'], style: const TextStyle(color: AppTheme.textLight, fontSize: 12)),
                          ],
                        ),
                        Text(tour['price'], style: const TextStyle(color: AppTheme.primaryColor, fontWeight: FontWeight.bold, fontSize: 16)),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // Helper widget to build the complex trip cards matching Figma
  Widget _buildTripCard({
    required String image,
    required String title,
    required String location,
    required String date,
    required String time,
    required String guideName,
    required String guideAvatar,
    String? statusOverlay,
    Color? statusOverlayColor,
    bool isBidding = false,
    bool showOptionsIcon = false,
    required List<String> actions,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 2)),
        ],
      ),
      child: Column(
        children: [
          // Image part
          Container(
            height: 140,
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
              image: DecorationImage(
                image: NetworkImage(image),
                fit: BoxFit.cover,
              ),
            ),
            child: Stack(
              children: [
                Container(
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                    gradient: LinearGradient(
                      colors: [Colors.black.withOpacity(0.4), Colors.transparent, Colors.black.withOpacity(0.4)],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
                ),
                if (statusOverlay != null)
                  Positioned(
                    top: 12,
                    left: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: statusOverlayColor ?? Colors.transparent, // Default to transparent for "Mark finished"
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: Colors.white, width: 1),
                      ),
                      child: Row(
                        children: [
                          if (statusOverlay == 'Mark finished') const Icon(Icons.check, color: Colors.white, size: 14),
                          if (statusOverlay == 'Mark finished') const SizedBox(width: 4),
                          Text(statusOverlay, style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                  ),
                if (showOptionsIcon)
                  Positioned(
                    top: 12,
                    right: 12,
                    child: const Icon(Icons.more_horiz, color: Colors.white),
                  ),
                Positioned(
                  bottom: 12,
                  left: 12,
                  child: Row(
                    children: [
                      const Icon(Icons.location_on, color: Colors.white, size: 16),
                      const SizedBox(width: 4),
                      Text(location, style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Info part
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          const Icon(Icons.calendar_today, size: 14, color: AppTheme.textLight),
                          const SizedBox(width: 6),
                          Text(date, style: const TextStyle(color: AppTheme.textLight, fontSize: 12)),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          const Icon(Icons.schedule, size: 14, color: AppTheme.textLight),
                          const SizedBox(width: 6),
                          Text(time, style: const TextStyle(color: AppTheme.textLight, fontSize: 12)),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          Icon(isBidding ? Icons.person_outline : Icons.person, size: 14, color: isBidding ? AppTheme.textLight : AppTheme.textDark),
                          const SizedBox(width: 6),
                          Text(guideName, style: TextStyle(color: isBidding ? AppTheme.textLight : AppTheme.textDark, fontSize: 12)),
                        ],
                      ),
                    ],
                  ),
                ),
                // Guide Avatar
                if (isBidding)
                  SizedBox(
                    width: 60,
                    height: 40,
                    child: Stack(
                      children: [
                        Positioned(
                          right: 0,
                          child: CircleAvatar(
                            radius: 20,
                            backgroundImage: NetworkImage('https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=200&q=80'),
                          ),
                        ),
                        Positioned(
                          right: 20,
                          child: CircleAvatar(
                            radius: 20,
                            backgroundColor: Colors.white,
                            child: CircleAvatar(
                              radius: 18,
                              backgroundImage: NetworkImage('https://images.unsplash.com/photo-1531427186611-ecfd6d936c79?w=200&q=80'),
                            ),
                          ),
                        ),
                        Positioned(
                          right: 0,
                          child: CircleAvatar(
                            radius: 20,
                            backgroundColor: Colors.black.withOpacity(0.5),
                            child: const Text('+3', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12)),
                          ),
                        ),
                      ],
                    ),
                  )
                else if (guideAvatar.isNotEmpty)
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: AppTheme.primaryColor, width: 2),
                      image: DecorationImage(image: NetworkImage(guideAvatar), fit: BoxFit.cover),
                    ),
                  ),
              ],
            ),
          ),
          // Actions part
          if (actions.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(left: 16, right: 16, bottom: 16),
              child: Row(
                children: actions.map((action) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: GestureDetector(
                      onTap: () {
                        final tripPayload = {
                          'title': title,
                          'location': location,
                          'date': date,
                          'time': time,
                          'guideName': guideName,
                          'guideAvatar': guideAvatar,
                          'image': image,
                          'price': '\$20.00',
                          'statusOverlay': statusOverlay,
                          'isBidding': isBidding,
                          'actions': actions,
                        };

                        if (action == 'Detail') {
                          Navigator.pushNamed(context, '/my_trip_detail', arguments: tripPayload);
                        } else if (action == 'Pay') {
                          Navigator.pushNamed(context, '/payment', arguments: tripPayload);
                        } else if (action == 'Chat') {
                          Navigator.pushNamed(context, '/chat_detail', arguments: {
                            'name': guideName,
                            'avatar': guideAvatar,
                          });
                        }
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
                        decoration: BoxDecoration(
                          border: Border.all(color: AppTheme.primaryColor, width: 1.5),
                          borderRadius: BorderRadius.circular(20),
                          color: Colors.transparent, // Ensure it's clickable everywhere
                        ),
                        child: Row(
                          children: [
                            if (action == 'Chat') const Icon(Icons.chat_bubble_outline, color: AppTheme.primaryColor, size: 14),
                            if (action == 'Pay') const Icon(Icons.payment, color: AppTheme.primaryColor, size: 14),
                            if (action != 'Detail') const SizedBox(width: 4),
                            Text(action, style: const TextStyle(color: AppTheme.primaryColor, fontSize: 12, fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
        ],
      ),
    );
  }
}
