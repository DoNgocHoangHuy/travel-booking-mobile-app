import 'package:flutter/material.dart';
import '../theme.dart';

class ToursMoreScreen extends StatefulWidget {
  const ToursMoreScreen({Key? key}) : super(key: key);

  @override
  State<ToursMoreScreen> createState() => _ToursMoreScreenState();
}

class _ToursMoreScreenState extends State<ToursMoreScreen> {
  final List<Map<String, dynamic>> _tours = [
    {'title': 'Da Nang - Ba Na - Hoi An', 'price': '\$400.00', 'image': 'https://images.unsplash.com/photo-1559592413-7cec4d0cae2b?w=800&q=80', 'duration': '3 days', 'date': 'Jan 30, 2020', 'likes': 1247, 'liked': false, 'saved': false},
    {'title': 'Melbourne - Sydney', 'price': '\$600.00', 'image': 'https://images.unsplash.com/photo-1583417319070-4a69db38a482?w=800&q=80', 'duration': '3 days', 'date': 'Jan 30, 2020', 'likes': 1247, 'liked': true, 'saved': true},
    {'title': 'Hanoi - Ha Long Bay', 'price': '\$300.00', 'image': 'https://images.unsplash.com/photo-1555921015-5532091f6026?w=800&q=80', 'duration': '3 days', 'date': 'Jan 30, 2020', 'likes': 1247, 'liked': false, 'saved': false},
    {'title': 'Da Nang - Ba Na - Hoi An', 'price': '\$400.00', 'image': 'https://images.unsplash.com/photo-1559592413-7cec4d0cae2b?w=800&q=80', 'duration': '3 days', 'date': 'Jan 30, 2020', 'likes': 1247, 'liked': false, 'saved': true},
    {'title': 'Melbourne - Sydney', 'price': '\$600.00', 'image': 'https://images.unsplash.com/photo-1583417319070-4a69db38a482?w=800&q=80', 'duration': '3 days', 'date': 'Jan 30, 2020', 'likes': 1247, 'liked': true, 'saved': false},
    {'title': 'Hanoi - Ha Long Bay', 'price': '\$300.00', 'image': 'https://images.unsplash.com/photo-1555921015-5532091f6026?w=800&q=80', 'duration': '3 days', 'date': 'Jan 30, 2020', 'likes': 1247, 'liked': false, 'saved': false},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            backgroundColor: AppTheme.primaryColor,
            expandedHeight: 250,
            floating: false,
            pinned: true,
            iconTheme: const IconThemeData(color: Colors.white),
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                children: [
                  Container(
                    height: 250,
                    width: double.infinity,
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image: NetworkImage('https://images.unsplash.com/photo-1540541338287-41700207dee6?w=800&q=80'),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Container(
                    height: 250,
                    width: double.infinity,
                    color: Colors.black.withOpacity(0.3),
                  ),
                  Positioned(
                    top: 100,
                    left: 20,
                    right: 40,
                    child: const Text(
                      'Plenty of amazing of tours are\nwaiting for you',
                      style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold, height: 1.2),
                    ),
                  ),
                  Positioned(
                    bottom: 20, 
                    left: 20,
                    right: 20,
                    child: GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(context, '/search');
                      },
                      child: Container(
                        height: 48,
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                          boxShadow: [
                            BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 10, offset: const Offset(0, 5)),
                          ],
                        ),
                        child: Row(
                          children: const [
                            Icon(Icons.search, color: AppTheme.textLight),
                            SizedBox(width: 12),
                            Text('Hi, where do you want to explore?', style: TextStyle(color: AppTheme.textLight, fontSize: 14)),
                          ],
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 10)),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final tour = _tours[index];
                  return GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(context, '/tour_detail', arguments: tour);
                    },
                    child: Container(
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
                    ),
                  );
                },
                childCount: _tours.length,
              ),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 40)),
        ],
      ),
    );
  }
}
