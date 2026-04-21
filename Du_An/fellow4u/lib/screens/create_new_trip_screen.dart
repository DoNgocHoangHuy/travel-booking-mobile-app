import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../theme.dart';

class CreateNewTripScreen extends StatefulWidget {
  const CreateNewTripScreen({Key? key}) : super(key: key);

  @override
  State<CreateNewTripScreen> createState() => _CreateNewTripScreenState();
}

class _CreateNewTripScreenState extends State<CreateNewTripScreen> {
  int _travelers = 1;
  bool _isSaving = false;
  final TextEditingController _locationController = TextEditingController(text: 'Danang, Vietnam');
  final TextEditingController _dateController = TextEditingController();
  final TextEditingController _fromTimeController = TextEditingController();
  final TextEditingController _toTimeController = TextEditingController();
  final TextEditingController _feeController = TextEditingController();
  final TextEditingController _languageController = TextEditingController();

  final List<Map<String, dynamic>> _attractions = [
    {'name': 'Dragon Bridge', 'image': 'https://images.unsplash.com/photo-1559592413-7cec4d0cae2b?w=400&q=80', 'selected': true},
    {'name': 'Cham Museum', 'image': 'https://images.unsplash.com/photo-1583417319070-4a69db38a482?w=400&q=80', 'selected': false},
    {'name': 'My Khe Beach', 'image': 'https://images.unsplash.com/photo-1499793983690-e29da59ef1c2?w=400&q=80', 'selected': true},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Create New Trip',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionTitle('Where you want to explore'),
            _buildTextField(
              hintText: 'Danang, Vietnam',
              icon: Icons.location_on_outlined,
            ),
            const SizedBox(height: 24),

            _buildSectionTitle('Date'),
            _buildTextField(
              hintText: 'mm/dd/yy',
              icon: Icons.calendar_today_outlined,
            ),
            const SizedBox(height: 24),

            _buildSectionTitle('Time'),
            Row(
              children: [
                Expanded(
                  child: _buildTextField(
                    hintText: 'From',
                    icon: Icons.schedule,
                  ),
                ),
                const SizedBox(width: 24),
                Expanded(
                  child: _buildTextField(
                    hintText: 'To',
                    icon: Icons.schedule,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            _buildSectionTitle('Number of travelers'),
            const SizedBox(height: 12),
            Row(
              children: [
                _buildStepperButton(
                  icon: Icons.arrow_drop_down,
                  onTap: () {
                    if (_travelers > 1) {
                      setState(() => _travelers--);
                    }
                  },
                ),
                Container(
                  width: 50,
                  alignment: Alignment.center,
                  decoration: const BoxDecoration(
                    border: Border(bottom: BorderSide(color: Colors.grey, width: 0.5)),
                  ),
                  child: Text(
                    '$_travelers',
                    style: const TextStyle(fontSize: 16),
                  ),
                ),
                _buildStepperButton(
                  icon: Icons.arrow_drop_up,
                  onTap: () {
                    setState(() => _travelers++);
                  },
                ),
              ],
            ),
            const SizedBox(height: 24),

            _buildSectionTitle('Fee'),
            _buildTextField(
              hintText: 'Fee',
              icon: Icons.monetization_on_outlined,
              suffixText: '(\$/hour)',
            ),
            const SizedBox(height: 24),

            _buildSectionTitle('Guide\'s Language'),
            _buildTextField(
              hintText: 'Korean, English',
              icon: Icons.language,
            ),
            const SizedBox(height: 32),

            _buildSectionTitle('Attractions'),
            const SizedBox(height: 16),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _attractions.length + 1, // +1 for Add New button
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 1.5,
              ),
              itemBuilder: (context, index) {
                if (index == 0) {
                  return GestureDetector(
                    onTap: () async {
                      final result = await Navigator.pushNamed(context, '/add_attraction');
                      if (result != null && result is List) {
                        setState(() {
                          for (var place in result) {
                            if (place is Map<String, dynamic>) {
                              // Avoid duplicates
                              if (!_attractions.any((a) => a['name'] == place['name'])) {
                                _attractions.insert(0, {
                                  'name': place['name'],
                                  'image': place['image'] ?? 'https://images.unsplash.com/photo-1540541338287-41700207dee6?w=400&q=80',
                                  'selected': true,
                                });
                              }
                            }
                          }
                        });
                      }
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: AppTheme.primaryColor),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Icon(Icons.add, color: AppTheme.primaryColor),
                          SizedBox(height: 4),
                          Text('Add New', style: TextStyle(color: AppTheme.primaryColor, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                  );
                }
                final attraction = _attractions[index - 1];
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      attraction['selected'] = !attraction['selected'];
                    });
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      image: DecorationImage(
                        image: NetworkImage(attraction['image']),
                        fit: BoxFit.cover,
                      ),
                    ),
                    child: Stack(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [Colors.transparent, Colors.black.withOpacity(0.7)],
                            ),
                          ),
                        ),
                        if (attraction['selected'])
                          const Positioned(
                            top: 8,
                            right: 8,
                            child: CircleAvatar(
                              radius: 12,
                              backgroundColor: AppTheme.primaryColor,
                              child: Icon(Icons.check, color: Colors.white, size: 16),
                            ),
                          ),
                        Positioned(
                          bottom: 8,
                          left: 8,
                          right: 8,
                          child: Text(
                            attraction['name'],
                            style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 40), // Spacing for bottom button
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: ElevatedButton(
            onPressed: _isSaving ? null : _createTrip,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.primaryColor,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              padding: const EdgeInsets.symmetric(vertical: 16),
              elevation: 0,
            ),
            child: _isSaving
              ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
              : const Text('DONE', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.bold,
        color: AppTheme.textDark,
      ),
    );
  }

  Widget _buildTextField({required String hintText, required IconData icon, String? suffixText}) {
    return TextField(
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: const TextStyle(color: AppTheme.textLight, fontSize: 14),
        prefixIcon: Icon(icon, color: AppTheme.textLight, size: 20),
        prefixIconConstraints: const BoxConstraints(minWidth: 32),
        suffixText: suffixText,
        suffixStyle: const TextStyle(color: AppTheme.textDark, fontSize: 14),
        enabledBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.grey, width: 0.5),
        ),
        focusedBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: AppTheme.primaryColor, width: 1.5),
        ),
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(vertical: 8),
      ),
    );
  }

  Widget _buildStepperButton({required IconData icon, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          borderRadius: BorderRadius.circular(4),
        ),
        child: Icon(icon, color: AppTheme.primaryColor, size: 20),
      ),
    );
  }

  Future<void> _createTrip() async {
    setState(() => _isSaving = true);
    try {
      final prefs = await SharedPreferences.getInstance();
      final userId = prefs.getString('user_id') ?? '69e735daecc54c26016bb012';
      final String baseUrl = kIsWeb ? 'http://localhost:5000' : 'http://10.0.2.2:5000';

      final selectedAttractions = _attractions
          .where((a) => a['selected'] == true)
          .map((a) => a['name'].toString())
          .toList();

      final response = await http.post(
        Uri.parse('$baseUrl/api/bookings'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'traveler_id': userId,
          'title': 'Trip to ${_locationController.text}',
          'city': _locationController.text,
          'date': _dateController.text,
          'time_from': _fromTimeController.text,
          'time_to': _toTimeController.text,
          'num_travelers': _travelers,
          'fee': _feeController.text,
          'language': _languageController.text,
          'attractions': selectedAttractions,
          'status': 'pending',
        }),
      );

      if (response.statusCode == 201) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Trip created successfully!'), backgroundColor: AppTheme.primaryColor),
        );
        Navigator.pop(context);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Failed: ${response.statusCode}')));
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: $e')));
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }
}
