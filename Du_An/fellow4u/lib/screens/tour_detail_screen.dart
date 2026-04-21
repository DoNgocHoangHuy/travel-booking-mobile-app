import 'package:flutter/material.dart';
import '../theme.dart';

class TourDetailScreen extends StatefulWidget {
  const TourDetailScreen({Key? key}) : super(key: key);

  @override
  State<TourDetailScreen> createState() => _TourDetailScreenState();
}

class _TourDetailScreenState extends State<TourDetailScreen> {
  int _selectedDay = 1;

  void _showShareBottomSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text('Share on', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: AppTheme.textDark)),
                      const SizedBox(height: 24),
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            _buildShareIcon(
                              color: const Color(0xff3b5998),
                              child: const Text('f', style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold, fontFamily: 'serif')),
                              label: 'Facebook'
                            ),
                            const SizedBox(width: 16),
                            _buildShareIcon(
                              color: const Color(0xffea4335), // Updated to Red for Google+
                              child: const Text('G+', style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.bold)),
                              label: 'Google'
                            ),
                            const SizedBox(width: 16),
                            _buildShareIcon(
                              color: const Color(0xfff9e000),
                              child: Stack(
                                alignment: Alignment.center,
                                children: const [
                                  Icon(Icons.chat_bubble, color: Colors.black, size: 36),
                                  Text('TALK', style: TextStyle(color: Color(0xfff9e000), fontSize: 10, fontWeight: FontWeight.bold)),
                                ],
                              ),
                              label: 'Kakao Talk'
                            ),
                            const SizedBox(width: 16),
                            _buildShareIcon(
                              color: const Color(0xff25d366),
                              child: const Icon(Icons.call, color: Colors.white, size: 32), // Custom whatsapp like icon
                              label: 'Whatsapp'
                            ),
                            const SizedBox(width: 16),
                            _buildShareIcon(
                              color: const Color(0xff1da1f2),
                              child: const Icon(Icons.flutter_dash, color: Colors.white, size: 32),
                              label: 'Twitter'
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Container(
                  width: double.infinity,
                  height: 60,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: TextButton(
                    onPressed: () => Navigator.pop(context),
                    style: TextButton.styleFrom(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                    ),
                    child: const Text('Cancel', style: TextStyle(color: AppTheme.primaryColor, fontWeight: FontWeight.bold, fontSize: 18)),
                  ),
                ),
              ],
            ),
          ),
        );
      }
    );
  }

  Widget _buildShareIcon({required Color color, required Widget child, required String label}) {
    return Column(
      children: [
        Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(16),
          ),
          alignment: Alignment.center,
          child: child,
        ),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(fontSize: 10, color: AppTheme.textDark)),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    // Retrieve the arguments passed from the previous screen
    final args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;

    final String title = args?['title']?.toString() ?? 'Da Nang - Ba Na - Hoi An';
    final String price = (args?['price'] != null) ? '\$${args!['price']}' : '\$400.00';
    final String imageUrl = args?['image_url']?.toString() ?? args?['image']?.toString() ?? 'https://images.unsplash.com/photo-1559592413-7cec4d0cae2b?w=800&q=80';
    final String duration = args?['duration']?.toString() ?? '2 days, 2 nights';
    final String date = args?['date']?.toString().split('T').first ?? 'Feb 12';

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
                errorBuilder: (context, error, stackTrace) => Container(color: Colors.blueGrey),
              ),
            ),
            iconTheme: const IconThemeData(color: Colors.white),
            actions: [
              IconButton(icon: const Icon(Icons.share), onPressed: _showShareBottomSheet),
              IconButton(icon: const Icon(Icons.favorite_border), onPressed: () {}),
              IconButton(icon: const Icon(Icons.bookmark_border), onPressed: () {}),
            ],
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
                      Expanded(
                        child: Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppTheme.textDark)),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(price, style: const TextStyle(color: AppTheme.primaryColor, fontWeight: FontWeight.bold, fontSize: 18)),
                          const Text('\$460.00', style: TextStyle(color: AppTheme.textLight, fontSize: 12, decoration: TextDecoration.lineThrough)),
                        ],
                      )
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: const [
                      Icon(Icons.star, color: Colors.amber, size: 14),
                      Icon(Icons.star, color: Colors.amber, size: 14),
                      Icon(Icons.star, color: Colors.amber, size: 14),
                      Icon(Icons.star, color: Colors.amber, size: 14),
                      Icon(Icons.star_half, color: Colors.amber, size: 14),
                      SizedBox(width: 8),
                      Text('145 Reviews', style: TextStyle(color: AppTheme.textLight, fontSize: 12)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: const [
                       Text('Provider: ', style: TextStyle(color: AppTheme.textLight, fontSize: 14)),
                       Text('dulichviet', style: TextStyle(color: AppTheme.primaryColor, fontSize: 14, fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(color: Colors.grey.shade300),
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Summary', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                        const SizedBox(height: 20),
                        const Text('Itinerary', style: TextStyle(color: AppTheme.textLight, fontSize: 13)),
                        const SizedBox(height: 4),
                        Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                        const SizedBox(height: 16),
                        const Text('Duration', style: TextStyle(color: AppTheme.textLight, fontSize: 13)),
                        const SizedBox(height: 4),
                        Text(duration, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                        const SizedBox(height: 16),
                        const Text('Departure Date', style: TextStyle(color: AppTheme.textLight, fontSize: 13)),
                        const SizedBox(height: 4),
                        Text(date, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                        const SizedBox(height: 16),
                        const Text('Departure Place', style: TextStyle(color: AppTheme.textLight, fontSize: 13)),
                        const SizedBox(height: 4),
                        const Text('Ho Chi Minh', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 30),
                  Row(
                    children: const [
                      Icon(Icons.map_outlined, color: AppTheme.textDark, size: 24),
                      SizedBox(width: 12),
                      Text('Schedule', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20, color: AppTheme.textDark)),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      _buildTabButton(1, 'Day 1'),
                      const SizedBox(width: 12),
                      _buildTabButton(2, 'Day 2'),
                    ],
                  ),
                  const SizedBox(height: 24),
                  const Text('Ho Chi Minh - Da Nang', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 20),
                  _buildTimelineItem('6:00AM', 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled.'),
                  _buildTimelineItem('10:00AM', 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled.'),
                  _buildTimelineItem('1:00PM', 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled.\n\nIt has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets.'),
                  _buildTimelineItem('8:00PM', 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled.', isLast: true),
                  
                  const SizedBox(height: 30),
                  Row(
                    children: const [
                      Icon(Icons.monetization_on_outlined, color: AppTheme.textDark, size: 24),
                      SizedBox(width: 12),
                      Text('Price', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20, color: AppTheme.textDark)),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(color: Colors.grey.shade300),
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        _buildPriceBorderRow('Adult (>10 years old)', '\$400.00', true),
                        _buildPriceBorderRow('Child (5 - 10 years old)', '\$320.00', true),
                        _buildPriceBorderRow('Child (<5 years old)', 'Free', false),
                      ],
                    ),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: SizedBox(
            height: 56,
            child: ElevatedButton(
              onPressed: _showShareBottomSheet,
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              ),
              child: const Text('BOOK THIS TOUR', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTabButton(int day, String title) {
    bool isSelected = _selectedDay == day;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedDay = day;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? AppTheme.primaryColor : Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: isSelected ? null : Border.all(color: Colors.grey.shade300),
        ),
        child: Text(
          title,
          style: TextStyle(
            color: isSelected ? Colors.white : AppTheme.textLight,
            fontSize: 14,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal
          ),
        ),
      ),
    );
  }

  Widget _buildTimelineItem(String time, String description, {bool isLast = false}) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Container(
                margin: const EdgeInsets.only(top: 4),
                width: 14,
                height: 14,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppTheme.primaryColor, width: 4),
                ),
              ),
              if (!isLast)
                Expanded(
                  child: Container(
                    width: 2,
                    color: Colors.grey.shade200,
                  ),
                )
            ],
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 30),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(time, style: const TextStyle(color: AppTheme.primaryColor, fontWeight: FontWeight.bold, fontSize: 14)),
                  const SizedBox(height: 8),
                  Text(description, style: const TextStyle(color: AppTheme.textLight, fontSize: 13, height: 1.6)),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildPriceBorderRow(String label, String price, bool borderBottom) {
    return Container(
      decoration: BoxDecoration(
        border: borderBottom ? Border(bottom: BorderSide(color: Colors.grey.shade200)) : null,
      ),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
              decoration: BoxDecoration(
                border: Border(right: BorderSide(color: Colors.grey.shade200)),
              ),
              child: Text(label, style: const TextStyle(color: AppTheme.textLight, fontSize: 14)),
            ),
          ),
          Expanded(
            flex: 1,
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
              child: Text(price, style: const TextStyle(fontWeight: FontWeight.bold, color: AppTheme.textDark, fontSize: 14), textAlign: TextAlign.center),
            ),
          ),
        ],
      ),
    );
  }
}
