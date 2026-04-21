import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../theme.dart';

class AddNewAttractionScreen extends StatefulWidget {
  const AddNewAttractionScreen({Key? key}) : super(key: key);

  @override
  State<AddNewAttractionScreen> createState() => _AddNewAttractionScreenState();
}

class _AddNewAttractionScreenState extends State<AddNewAttractionScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<dynamic> _results = [];
  List<Map<String, dynamic>> _selected = [];
  bool _isLoading = false;

  Future<void> _search(String query) async {
    setState(() => _isLoading = true);
    try {
      final String baseUrl = kIsWeb ? 'http://localhost:5000' : 'http://10.0.2.2:5000';
      final response = await http.get(
        Uri.parse('$baseUrl/api/attractions?q=$query'),
      );
      if (response.statusCode == 200) {
        setState(() {
          _results = json.decode(response.body);
        });
      }
    } catch (e) {
      debugPrint('Error searching: $e');
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  void initState() {
    super.initState();
    _search(''); // Load all attractions on open
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('New Attractions', style: TextStyle(color: AppTheme.textDark, fontWeight: FontWeight.bold)),
        leading: IconButton(
          icon: const Icon(Icons.close, color: AppTheme.textDark),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context, _selected); // return selected back to ChooseTripScreen
            },
            child: const Text('DONE', style: TextStyle(color: AppTheme.primaryColor, fontWeight: FontWeight.bold)),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: TextField(
                controller: _searchController,
                autofocus: true,
                onChanged: _search,
                decoration: const InputDecoration(
                  hintText: 'Type a Place',
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  prefixIcon: Icon(Icons.search, color: AppTheme.textLight),
                ),
              ),
            ),
            const SizedBox(height: 20),
            if (_isLoading)
              const Center(child: CircularProgressIndicator())
            else
              Expanded(
                child: ListView.builder(
                  itemCount: _results.length,
                  itemBuilder: (context, index) {
                    final place = _results[index];
                    final name = place['name'] as String;
                    final isSelected = _selected.any((s) => s['name'] == name);
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          if (isSelected) {
                            _selected.removeWhere((s) => s['name'] == name);
                          } else {
                            _selected.add(place as Map<String, dynamic>);
                          }
                        });
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(name, style: const TextStyle(fontSize: 16, color: AppTheme.textDark)),
                                  Text(place['city'] ?? '', style: const TextStyle(fontSize: 12, color: AppTheme.textLight)),
                                ],
                              ),
                            ),
                            if (isSelected)
                              const Icon(Icons.check_circle, color: AppTheme.primaryColor)
                            else
                              const Icon(Icons.add_circle_outline, color: AppTheme.textLight),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}
