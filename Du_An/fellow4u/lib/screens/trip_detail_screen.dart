import 'package:flutter/material.dart';
import '../theme.dart';
import '../constants/api_constants.dart';
import '../services/api_service.dart';
import '../services/user_service.dart';

class TripDetailScreen extends StatelessWidget {
  final Map<String, dynamic> trip;

const TripDetailScreen({super.key, required this.trip});

  void _showOptionsSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          margin: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
ListTile(
                leading: const Icon(Icons.edit_outlined, color: Colors.black54),
                title: const Text('Edit This Trip', style: TextStyle(fontWeight: FontWeight.bold)),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pushNamed(context, '/create_new_trip', arguments: trip);
                },
              ),
              const Divider(height: 1),
ListTile(
                leading: const Icon(Icons.delete_outline, color: Colors.black54),
                title: const Text('Delete This Trip', style: TextStyle(fontWeight: FontWeight.bold)),
                onTap: () {
                  Navigator.pop(context);
                  _showDeleteDialog(context);
                },
              ),
              const Divider(height: 1),
              ListTile(
                title: const Center(child: Text('Cancel', style: TextStyle(color: AppTheme.primaryColor, fontWeight: FontWeight.bold))),
                onTap: () => Navigator.pop(context),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showDeleteDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: const Center(child: Text('Delete This Trip', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18))),
          content: const Text('Are you sure you want to delete this trip?', textAlign: TextAlign.center),
          actionsAlignment: MainAxisAlignment.spaceEvenly,
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel', style: TextStyle(color: AppTheme.primaryColor, fontWeight: FontWeight.bold)),
            ),
TextButton(
              onPressed: () async {
                Navigator.pop(context); // Close dialog
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Trip deleted successfully'), backgroundColor: Colors.green)
                );
                Navigator.pop(context); // Back to my_trips
              },
              child: const Text('Delete', style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold)),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<String> actions = trip['actions'] as List<String>? ?? [];
    final List<String> attractions = trip['attractions'] as List<String>? ?? ['Ho Guom', 'Ho Hoan Kiem', 'Pho 12 Pho Kim Ma'];
    final bool isBidding = trip['isBidding'] == true || trip['statusOverlay'] == 'Bidding';
    final bool isWaiting = trip['statusOverlay'] == 'Waiting';

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Trip Detail', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.more_horiz, color: Colors.black),
            onPressed: () => _showOptionsSheet(context),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image Header with Avatar
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  height: 180,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    image: DecorationImage(
                      image: NetworkImage(trip['image'] ?? 'https://images.unsplash.com/photo-1544015759-22cbdd1bdcc6?w=800&q=80'),
                      fit: BoxFit.cover,
                    ),
                  ),
                  child: Stack(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [Colors.transparent, Colors.black.withOpacity(0.6)],
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 16,
                        left: 16,
                        child: Row(
                          children: [
                            const Icon(Icons.location_on, color: Colors.white, size: 16),
                            const SizedBox(width: 4),
                            Text(
                              trip['location'] ?? 'Location',
                              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                if (!isBidding)
                  Positioned(
                    bottom: -20,
                    right: 24,
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: AppTheme.primaryColor, width: 3),
                      ),
                      child: CircleAvatar(
                        radius: 20,
                        backgroundImage: NetworkImage(trip['guideAvatar'] ?? 'https://images.unsplash.com/photo-1539571696357-5a69c17a67c6?w=200&q=80'),
                      ),
                    ),
                  )
                else
                  Positioned(
                    bottom: -20,
                    right: 24,
                    child: SizedBox(
                      width: 60,
                      height: 40,
                      child: Stack(
                        children: [
                          Positioned(
                            right: 0,
                            child: CircleAvatar(
                              radius: 20,
                              backgroundImage: const NetworkImage('https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=200&q=80'),
                              backgroundColor: Colors.grey.shade200,
                            ),
                          ),
                          Positioned(
                            right: 20,
                            child: CircleAvatar(
                              radius: 20,
                              backgroundColor: Colors.white,
                              child: CircleAvatar(
                                radius: 18,
                                backgroundImage: const NetworkImage('https://images.unsplash.com/photo-1531427186611-ecfd6d936c79?w=200&q=80'),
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
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 40),

            _buildInfoRow('Date', trip['date'] ?? 'Feb 2, 2020'),
            const SizedBox(height: 16),
            _buildInfoRow('Time', trip['time'] ?? '8:00 AM - 10:00 AM'),
            const SizedBox(height: 16),
            _buildInfoRow('Guide', trip['guideName'] ?? 'Emmy', isGuide: !isBidding),
            const SizedBox(height: 16),
            _buildInfoRow('Number of Travelers', '${trip['travelers'] ?? 2}'),
            const SizedBox(height: 24),

            const Text('Attractions', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: attractions.map((attraction) {
                return Chip(
                  backgroundColor: Colors.white,
                  side: const BorderSide(color: Colors.grey, width: 0.5),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  avatar: const Icon(Icons.location_on, color: AppTheme.primaryColor, size: 14),
                  label: Text(attraction, style: const TextStyle(fontSize: 12)),
                  padding: EdgeInsets.zero,
                );
              }).toList(),
            ),
            const SizedBox(height: 24),
            const Divider(),
            const SizedBox(height: 16),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Fee', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                Text(
                  trip['price'] ?? '\$20.00',
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.primaryColor),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Waiting State
            if (isWaiting)
              Container(
                alignment: Alignment.centerLeft,
                child: const Text(
                  'Please wait a minute for your Guide to confirm',
                  style: TextStyle(color: Colors.grey, fontSize: 12),
                ),
              )
            // Bidding State / Offers
            else if (isBidding)
              _buildOffersSection()
            // Default Bottom Actions
            else if (actions.isNotEmpty)
              Row(
                children: actions.map((action) {
                  if (action == 'Detail') return const SizedBox.shrink();

                  return Padding(
                    padding: const EdgeInsets.only(right: 12),
                    child: GestureDetector(
                      onTap: () {
                        if (action == 'Pay') {
                          Navigator.pushNamed(context, '/payment', arguments: trip);
                        } else if (action == 'Mark finished') {
                          Navigator.pop(context);
                        }
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                        decoration: BoxDecoration(
                          border: Border.all(color: AppTheme.primaryColor, width: 1.5),
                          borderRadius: BorderRadius.circular(20),
                          color: Colors.transparent,
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (action == 'Mark finished') const Icon(Icons.check, color: AppTheme.primaryColor, size: 16),
                            if (action == 'Chat') const Icon(Icons.chat_bubble_outline, color: AppTheme.primaryColor, size: 16),
                            if (action == 'Pay') const Icon(Icons.payment, color: AppTheme.primaryColor, size: 16),
                            const SizedBox(width: 6),
                            Text(action, style: const TextStyle(color: AppTheme.primaryColor, fontWeight: FontWeight.bold, fontSize: 12)),
                          ],
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildOffersSection() {
    // StatefulBuilder handles the "chosen" state without converting the whole widget to Stateful!
    int? chosenOfferId;
    
    final mockOffers = [
      {'id': 1, 'name': 'Khai Ho', 'rating': 5, 'reviews': 122, 'avatar': 'https://images.unsplash.com/photo-1531427186611-ecfd6d936c79?w=200&q=80', 'price': '\$10/hour'},
      {'id': 2, 'name': 'Tran Thao', 'rating': 5, 'reviews': 0, 'avatar': 'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=200&q=80', 'price': '\$8/hour'},
      {'id': 3, 'name': 'Herry', 'rating': 4, 'reviews': 79, 'avatar': 'https://images.unsplash.com/photo-1539571696357-5a69c17a67c6?w=200&q=80', 'price': '\$12/hour'},
    ];

    return StatefulBuilder(
      builder: (context, setLocalState) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Offers', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            ...mockOffers.map((offer) {
              final isChosen = chosenOfferId == offer['id'];
              return Container(
                margin: const EdgeInsets.only(bottom: 24),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      radius: 20,
                      backgroundImage: NetworkImage(offer['avatar'] as String),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(offer['name'] as String, style: const TextStyle(fontWeight: FontWeight.bold)),
                              if (isChosen)
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: AppTheme.primaryColor,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: const Text('Chosen', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                                )
                              else
                                GestureDetector(
                                  onTap: () {
                                    showModalBottomSheet(
                                      context: context,
                                      backgroundColor: Colors.transparent,
                                      builder: (bottomSheetContext) {
                                        return Container(
                                          margin: const EdgeInsets.all(16),
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius: BorderRadius.circular(16),
                                          ),
                                          child: Column(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              ListTile(
                                                leading: const Icon(Icons.chat_bubble_outline, color: Colors.black54),
                                                title: Text('Chat with ${offer['name']}', style: const TextStyle(fontWeight: FontWeight.bold)),
                                                onTap: () => Navigator.pop(bottomSheetContext),
                                              ),
                                              const Divider(height: 1),
                                              ListTile(
                                                leading: const Icon(Icons.check_circle_outline, color: Colors.black54),
                                                title: Text('Choose ${offer['name']}', style: const TextStyle(fontWeight: FontWeight.bold)),
                                                onTap: () {
                                                  Navigator.pop(bottomSheetContext);
                                                  setLocalState(() => chosenOfferId = offer['id'] as int); // Update the StatefulBuilder
                                                },
                                              ),
                                              const Divider(height: 1),
                                              ListTile(
                                                title: const Center(child: Text('Cancel', style: TextStyle(color: AppTheme.primaryColor, fontWeight: FontWeight.bold))),
                                                onTap: () => Navigator.pop(bottomSheetContext),
                                              ),
                                            ],
                                          ),
                                        );
                                      },
                                    );
                                  },
                                  child: const Icon(Icons.more_horiz, color: Colors.grey),
                                ),
                            ],
                          ),
                          Row(
                            children: [
                              ...List.generate(5, (index) => Icon(Icons.star, size: 12, color: index < (offer['rating'] as int) ? Colors.amber : Colors.grey.shade300)),
                              const SizedBox(width: 4),
                              Text('${offer['reviews']} reviews', style: const TextStyle(color: Colors.grey, fontSize: 10)),
                            ],
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s.',
                            style: TextStyle(color: Colors.grey, fontSize: 11),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              const Text('Offer fee', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                              const SizedBox(width: 8),
                              Text(offer['price'] as String, style: const TextStyle(color: AppTheme.primaryColor, fontWeight: FontWeight.bold, fontSize: 12)),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ],
        );
      },
    );
  }

  Widget _buildInfoRow(String label, String value, {bool isGuide = false}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 140,
          child: Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
        ),
        Expanded(
          child: Text(
            value,
            style: TextStyle(
              color: isGuide ? AppTheme.primaryColor : AppTheme.textDark,
              fontWeight: isGuide ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ),
      ],
    );
  }
}
