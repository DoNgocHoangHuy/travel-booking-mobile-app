import 'package:flutter/material.dart';
import '../theme.dart';

class GuidesMoreScreen extends StatelessWidget {
  const GuidesMoreScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> guides = [
      {'name': 'Tuan Tran', 'location': 'Danang, Vietnam', 'image': 'https://images.unsplash.com/photo-1539571696357-5a69c17a67c6?w=400&q=80', 'reviews': '127 Reviews'},
      {'name': 'Emmy', 'location': 'Hanoi, Vietnam', 'image': 'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=400&q=80', 'reviews': '130 Reviews'},
      {'name': 'Linh Hana', 'location': 'Danang, Vietnam', 'image': 'https://images.unsplash.com/photo-1517841905240-472988babdf9?w=400&q=80', 'reviews': '127 Reviews'},
      {'name': 'Khai Ho', 'location': 'Ho Chi Minh, Vietnam', 'image': 'https://images.unsplash.com/photo-1531427186611-ecfd6d936c79?w=400&q=80', 'reviews': '127 Reviews'},
      {'name': 'Tuan Tran', 'location': 'Danang, Vietnam', 'image': 'https://images.unsplash.com/photo-1539571696357-5a69c17a67c6?w=400&q=80', 'reviews': '127 Reviews'},
      {'name': 'Emmy', 'location': 'Hanoi, Vietnam', 'image': 'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=400&q=80', 'reviews': '130 Reviews'},
      {'name': 'Linh Hana', 'location': 'Danang, Vietnam', 'image': 'https://images.unsplash.com/photo-1517841905240-472988babdf9?w=400&q=80', 'reviews': '127 Reviews'},
      {'name': 'Khai Ho', 'location': 'Ho Chi Minh, Vietnam', 'image': 'https://images.unsplash.com/photo-1531427186611-ecfd6d936c79?w=400&q=80', 'reviews': '127 Reviews'},
      {'name': 'Linh Chi', 'location': 'Hai Phong, Vietnam', 'image': 'https://images.unsplash.com/photo-1531427186611-ecfd6d936c79?w=400&q=80', 'reviews': '125 Reviews'},
      {'name': 'Linh Chi', 'location': 'Hai Phong, Vietnam', 'image': 'https://images.unsplash.com/photo-1531427186611-ecfd6d936c79?w=400&q=80', 'reviews': '125 Reviews'},
    ];

    return Scaffold(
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
                        image: NetworkImage('https://images.unsplash.com/photo-1501504905252-473c47e087f8?w=800&q=80'),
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
                      'Book your own private local\nGuide and explore the city',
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
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 24,
                childAspectRatio: 0.75, // Matches the approximate aspect ratio in the screenshot
              ),
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final guide = guides[index];
                  return GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(context, '/guide_profile', arguments: guide);
                    },
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.teal.shade100,
                              borderRadius: BorderRadius.circular(16),
                              image: DecorationImage(
                                image: NetworkImage(guide['image']!),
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
                                      Text(guide['reviews']!, style: const TextStyle(color: Colors.white, fontSize: 10)),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(guide['name']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14), maxLines: 1, overflow: TextOverflow.ellipsis),
                        Row(
                          children: [
                            const Icon(Icons.location_on, color: AppTheme.primaryColor, size: 14),
                            Expanded(child: Text(guide['location']!, style: const TextStyle(color: AppTheme.primaryColor, fontSize: 12), maxLines: 1, overflow: TextOverflow.ellipsis)),
                          ],
                        ),
                      ],
                    ),
                  );
                },
                childCount: guides.length,
              ),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 40)),
        ],
      ),
    );
  }
}
