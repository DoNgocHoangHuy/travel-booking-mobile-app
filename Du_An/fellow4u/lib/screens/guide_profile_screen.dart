import 'package:flutter/material.dart';
import '../theme.dart';

class GuideProfileScreen extends StatelessWidget {
  const GuideProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Retrieve the arguments passed from the previous screen
    final args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;

    final String name = args?['name']?.toString() ?? 'Tuan Tran';
    final String location = args?['location']?.toString() ?? 'Danang, Vietnam';
    final String imageUrl = args?['avatar']?.toString() ?? args?['image']?.toString() ?? 'https://images.unsplash.com/photo-1539571696357-5a69c17a67c6?w=400&q=80';

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            backgroundColor: Colors.transparent,
            expandedHeight: 250,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Image.network(
                imageUrl,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(color: Colors.brown.shade200),
              ),
            ),
            iconTheme: const IconThemeData(color: Colors.white),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(name, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppTheme.textDark)),
                          Row(
                            children: const [
                              Icon(Icons.star, color: Colors.amber, size: 16),
                              Icon(Icons.star, color: Colors.amber, size: 16),
                              Icon(Icons.star, color: Colors.amber, size: 16),
                              Icon(Icons.star, color: Colors.amber, size: 16),
                              Icon(Icons.star_half, color: Colors.amber, size: 16),
                              SizedBox(width: 8),
                              Text('127 Reviews', style: TextStyle(color: AppTheme.textLight, fontSize: 12)),
                            ],
                          ),
                          Text(location, style: const TextStyle(color: AppTheme.primaryColor, fontSize: 12)),
                        ],
                      ),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.pushNamed(context, '/choose_trip');
                        },
                        child: const Text('CHOOSE THIS GUIDE'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Short introduction: Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.',
                    style: TextStyle(color: AppTheme.textLight, fontSize: 13, height: 1.5),
                  ),
                  const SizedBox(height: 20),
                  Container(
                    height: 180,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      image: DecorationImage(
                        image: NetworkImage(imageUrl),
                        fit: BoxFit.cover,
                      ),
                    ),
                    child: Stack(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            color: Colors.black.withOpacity(0.2), // slight dark overlay
                          ),
                        ),
                        Center(
                          child: Container(
                            height: 48,
                            width: 48,
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.8),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(Icons.play_arrow, size: 30, color: AppTheme.primaryColor),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text('Price', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 10),
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey.shade300),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Column(
                      children: [
                        _buildPriceBorderRow('1 - 3 Travelers', '\$10/ hour', true),
                        _buildPriceBorderRow('4 - 6 Travelers', '\$14/ hour', true),
                        _buildPriceBorderRow('7 - 9 Travelers', '\$17/ hour', false),
                      ],
                    ),
                  ),
                  const SizedBox(height: 30),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('My Experiences', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: AppTheme.textDark)),
                    ],
                  ),
                  const SizedBox(height: 15),
                  _buildExperienceCard(
                    '2 Hour Bicycle Tour exploring HoiAn',
                    'HoiAn, Vietnam',
                    'Jan 25, 2020',
                    '1234 Likes',
                    [
                      'https://images.unsplash.com/photo-1559592413-7cec4d0cae2b?w=400&q=80',
                      'https://images.unsplash.com/photo-1555921015-5532091f6026?w=400&q=80',
                      'https://images.unsplash.com/photo-1583417319070-4a69db38a482?w=400&q=80',
                    ],
                  ),
                  const SizedBox(height: 20),
                   _buildExperienceCard(
                    'Food tour in Danang',
                    'Danang, Vietnam',
                    'Jan 20, 2020',
                    '234 Likes',
                    [
                      'https://images.unsplash.com/photo-1504674900247-0877df9cc836?w=400&q=80',
                      'https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?w=400&q=80',
                      'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=400&q=80',
                    ],
                  ),
                  const SizedBox(height: 30),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Reviews', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: AppTheme.textDark)),
                      const Text('SEE MORE', style: TextStyle(color: AppTheme.primaryColor, fontWeight: FontWeight.bold, fontSize: 12)),
                    ],
                  ),
                  const SizedBox(height: 15),
                  _buildReviewCard(
                    'Pena Valdez',
                    'Jan 22, 2020',
                    5,
                    'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries.',
                    'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=200&q=80'
                  ),
                  const SizedBox(height: 20),
                  _buildReviewCard(
                    'Daehyun',
                    'Jan 22, 2020',
                    5,
                    'Many desktop publishing packages and web page editors now use Lorem Ipsum as their default model text, and a search for \'lorem ipsum\'',
                    'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?w=200&q=80'
                  ),
                  const SizedBox(height: 20),
                  _buildReviewCard(
                    'Burns Marks',
                    'Jan 22, 2020',
                    5,
                    'There are many variations of passages of Lorem Ipsum available, but the majority have suffered alteration in some form, by injected humour, or randomised words which don\'t look even slightly believable.',
                    'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=200&q=80'
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPriceBorderRow(String label, String price, bool borderBottom) {
    return Container(
      decoration: BoxDecoration(
        border: borderBottom ? Border(bottom: BorderSide(color: Colors.grey.shade300)) : null,
      ),
      child: Row(
        children: [
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
              decoration: BoxDecoration(
                border: Border(right: BorderSide(color: Colors.grey.shade300)),
              ),
              child: Text(label, style: const TextStyle(color: AppTheme.textLight, fontSize: 13), textAlign: TextAlign.center),
            ),
          ),
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
              child: Text(price, style: const TextStyle(fontWeight: FontWeight.bold, color: AppTheme.textDark, fontSize: 13), textAlign: TextAlign.center),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExperienceCard(String title, String location, String date, String likes, List<String> images) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 150,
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
                const SizedBox(width: 2), // Thin white gap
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
                      const SizedBox(height: 2), // Thin white gap
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            image: DecorationImage(image: NetworkImage(images[2]), fit: BoxFit.cover),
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
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: AppTheme.textDark)),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.location_on, color: AppTheme.primaryColor, size: 14),
                    const SizedBox(width: 2),
                    Text(location, style: const TextStyle(color: AppTheme.primaryColor, fontSize: 11)),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(date, style: const TextStyle(color: AppTheme.textLight, fontSize: 11)),
                    Row(
                      children: [
                        const Icon(Icons.favorite_border, color: AppTheme.textLight, size: 14),
                        const SizedBox(width: 4),
                        Text(likes, style: const TextStyle(color: AppTheme.textLight, fontSize: 11)),
                      ],
                    )
                  ],
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildReviewCard(String name, String date, int stars, String comment, String avatar) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CircleAvatar(
          radius: 20,
          backgroundImage: NetworkImage(avatar),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: AppTheme.textDark)),
              const SizedBox(height: 2),
              Row(
                children: [
                   Row(
                      children: List.generate(5, (index) => Icon(
                        index < stars ? Icons.star : Icons.star_border,
                        color: Colors.amber,
                        size: 12,
                      )),
                    ),
                  const SizedBox(width: 8),
                  Text(date, style: const TextStyle(color: AppTheme.textLight, fontSize: 11)),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                comment,
                style: const TextStyle(color: AppTheme.textLight, fontSize: 12, height: 1.4),
              )
            ],
          ),
        )
      ],
    );
  }
}
