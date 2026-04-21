import 'package:flutter/material.dart';
import '../theme.dart';

class MyJourneysProfileScreen extends StatelessWidget {
  const MyJourneysProfileScreen({Key? key}) : super(key: key);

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
        title: const Text('My Journeys', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            GestureDetector(
              onTap: () => Navigator.pushNamed(context, '/add_journey'),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: AppTheme.primaryColor),
                ),
                alignment: Alignment.center,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Icon(Icons.add, color: AppTheme.primaryColor, size: 20),
                    SizedBox(width: 8),
                    Text('Add Journey', style: TextStyle(color: AppTheme.primaryColor, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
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
              moreCount: 6,
            ),
          ],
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
    int? moreCount,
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
                      image: DecorationImage(image: NetworkImage(images[0]), fit: BoxFit.cover),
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
                            image: DecorationImage(image: NetworkImage(images[1]), fit: BoxFit.cover),
                          ),
                        ),
                      ),
                      const SizedBox(height: 2),
                      Expanded(
                         child: Stack(
                           fit: StackFit.expand,
                           children: [
                             Container(
                              decoration: BoxDecoration(
                                image: DecorationImage(image: NetworkImage(images[2]), fit: BoxFit.cover),
                              ),
                            ),
                            if (moreCount != null)
                              Container(
                                color: Colors.black.withOpacity(0.5),
                                alignment: Alignment.center,
                                child: Text('+$moreCount', style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                              )
                           ],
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
