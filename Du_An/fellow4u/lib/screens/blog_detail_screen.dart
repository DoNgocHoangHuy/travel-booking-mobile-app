import 'package:flutter/material.dart';
import '../theme.dart';

class BlogDetailScreen extends StatelessWidget {
  const BlogDetailScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    final String title = args?['title']?.toString() ?? 'New Destination in Danang City';
    final String date = args?['date']?.toString().split('T').first ?? 'Feb 5, 2020';
    final String imageUrl = args?['image_url']?.toString() ?? 'https://images.unsplash.com/photo-1555921015-5532091f6026?w=800&q=80';
    final String description = args?['description']?.toString() ?? 'Discover the amazing new sights...';

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Head Image
            Stack(
              children: [
                Image.network(imageUrl, fit: BoxFit.cover, height: 250, width: double.infinity),
                Positioned(
                  top: 40,
                  left: 16,
                  child: IconButton(
                    icon: const Icon(Icons.close, color: Colors.black, size: 28),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Likes and social
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: const [
                          Icon(Icons.favorite_border, color: AppTheme.primaryColor, size: 20),
                          SizedBox(width: 8),
                          Text('234 Likes', style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
                        ],
                      ),
                      Row(
                        children: const [
                          Icon(Icons.facebook, color: Colors.grey, size: 20), 
                          SizedBox(width: 16),
                          Icon(Icons.flutter_dash, color: Colors.grey, size: 20), 
                          SizedBox(width: 16),
                          Icon(Icons.chat_bubble_outline, color: Colors.grey, size: 20),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      const CircleAvatar(
                        radius: 16,
                        backgroundImage: NetworkImage('https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=200&q=80'),
                      ),
                      const SizedBox(width: 8),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Chul-Sun', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                          Row(
                            children: [
                              const Icon(Icons.calendar_today, size: 12, color: Colors.grey),
                              const SizedBox(width: 4),
                              Text(date, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                            ],
                          ),
                        ],
                      )
                    ],
                  ),
                  const SizedBox(height: 24),
                  Text(description, style: const TextStyle(color: Colors.black87, height: 1.5)),
                  const SizedBox(height: 16),
                  const Text('It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged.', style: TextStyle(color: Colors.black87, height: 1.5)),
                  
                  const SizedBox(height: 24),
                  // Video Placeholder
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(imageUrl, fit: BoxFit.cover, height: 200, width: double.infinity),
                      ),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(color: Colors.white.withOpacity(0.8), shape: BoxShape.circle),
                        child: const Icon(Icons.play_arrow, color: AppTheme.primaryColor, size: 32),
                      )
                    ],
                  ),
                  const SizedBox(height: 24),
                  Text('More about: $title', style: const TextStyle(color: AppTheme.primaryColor, fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 16),
                  const Text('Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type...', style: TextStyle(color: Colors.black87, height: 1.5)),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.network('https://images.unsplash.com/photo-1518548419970-58e3b4079ab2?w=400&q=80', height: 120, fit: BoxFit.cover),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.network('https://images.unsplash.com/photo-1539571696357-5a69c17a67c6?w=400&q=80', height: 120, fit: BoxFit.cover),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Text('Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type...', style: TextStyle(color: Colors.black87, height: 1.5)),
                  const SizedBox(height: 16),
                  const Text('It was popularised in the 1960s with the release of Letraset sheets (Link)', style: TextStyle(color: AppTheme.primaryColor, decoration: TextDecoration.underline)),
                  const SizedBox(height: 16),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(imageUrl, height: 200, width: double.infinity, fit: BoxFit.cover),
                  ),
                  const SizedBox(height: 24),
                  const Text('Header here: Lorem Ipsum is simply dummy text of the printing and typesetting industry', style: TextStyle(color: AppTheme.primaryColor, fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 16),
                  const Text('Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type...', style: TextStyle(color: Colors.black87, height: 1.5)),
                  const SizedBox(height: 16),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network('https://images.unsplash.com/photo-1555921015-5532091f6026?w=800&q=80', height: 200, width: double.infinity, fit: BoxFit.cover),
                  ),
                  const SizedBox(height: 24),
                  // Tags
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      _buildTag('#Vietnam Local Guide'),
                      _buildTag('#Hoi An'),
                      _buildTag('#Da Nang Local Tour'),
                      _buildTag('#Vietnam'),
                      _buildTag('#Guide'),
                    ],
                  ),
                  const SizedBox(height: 24),
                  const Divider(),
                  const SizedBox(height: 16),
                  // Likes and social (Bottom)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: const [
                          Icon(Icons.favorite_border, color: AppTheme.primaryColor, size: 20),
                          SizedBox(width: 8),
                          Text('234 Likes', style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
                        ],
                      ),
                      Row(
                        children: const [
                          Icon(Icons.facebook, color: Colors.grey, size: 20),
                          SizedBox(width: 16),
                          Icon(Icons.flutter_dash, color: Colors.grey, size: 20),
                          SizedBox(width: 16),
                          Icon(Icons.chat_bubble_outline, color: Colors.grey, size: 20),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  // Comments
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text('Comments (1)', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      Icon(Icons.keyboard_arrow_up, color: AppTheme.primaryColor),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const CircleAvatar(
                        radius: 16,
                        backgroundColor: Colors.blue,
                        child: Text('CH', style: TextStyle(color: Colors.white, fontSize: 12)),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Chul-Hwa Lee', style: TextStyle(fontWeight: FontWeight.bold)),
                            const SizedBox(height: 4),
                            const Text('Jan 13, 2020', style: TextStyle(color: Colors.grey, fontSize: 12)),
                            const SizedBox(height: 8),
                            const Text('It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.', style: TextStyle(color: Colors.black87, height: 1.4)),
                            const SizedBox(height: 8),
                            Row(
                              children: const [
                                Icon(Icons.chat_outlined, color: AppTheme.primaryColor, size: 16),
                                SizedBox(width: 6),
                                Text('Reply', style: TextStyle(color: AppTheme.primaryColor, fontWeight: FontWeight.bold, fontSize: 12)),
                              ],
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                  const SizedBox(height: 24),
                  Container(
                    height: 80,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey.shade300),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    alignment: Alignment.topLeft,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(4),
                          decoration: const BoxDecoration(color: AppTheme.primaryColor, shape: BoxShape.circle),
                          child: const Icon(Icons.more_horiz, color: Colors.white, size: 16),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: TextField(
                            maxLines: null,
                            decoration: InputDecoration(
                              hintText: 'Add Your Comment',
                              hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 14),
                              border: InputBorder.none,
                              isDense: true,
                              contentPadding: EdgeInsets.zero,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  
                  const SizedBox(height: 32),
                  const Text('Related Posts', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 16),
                  _buildRelatedPost('New Destination In Danang City', 'Feb 5, 2020', 'https://images.unsplash.com/photo-1559592413-7cec4d0cae2b?w=800&q=80'),
                  _buildRelatedPost('5 In-flight Tidbits', 'Feb 1, 2020', 'https://images.unsplash.com/photo-1436491865332-7a61a109cc05?w=800&q=80'),
                  _buildRelatedPost('Well Paired For This Tech Holiday', 'Jan 18, 2020', 'https://images.unsplash.com/photo-1540541338287-41700207dee6?w=800&q=80'),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTag(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(text, style: TextStyle(color: Colors.grey.shade600, fontSize: 12)),
    );
  }

  Widget _buildRelatedPost(String title, String date, String imageUrl) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
          const SizedBox(height: 4),
          Text(date, style: const TextStyle(color: Colors.grey, fontSize: 12)),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.network(imageUrl, height: 120, width: double.infinity, fit: BoxFit.cover),
          ),
        ],
      ),
    );
  }
}
