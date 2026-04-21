import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../theme.dart';

class AddPhotosScreen extends StatefulWidget {
  const AddPhotosScreen({Key? key}) : super(key: key);

  @override
  State<AddPhotosScreen> createState() => _AddPhotosScreenState();
}

class _AddPhotosScreenState extends State<AddPhotosScreen> {
  final List<int> _selectedIndexes = [1, 5];
  bool _isSaving = false;

  // Sample gallery photos (simulating device gallery)
  final List<String> _galleryPhotos = [
    'https://images.unsplash.com/photo-1522204523234-8729aa6e3d5f?w=400&q=80',
    'https://images.unsplash.com/photo-1555921015-5532091f6026?w=400&q=80',
    'https://images.unsplash.com/photo-1518548419970-58e3b4079ab2?w=400&q=80',
    'https://images.unsplash.com/photo-1539571696357-5a69c17a67c6?w=400&q=80',
    'https://images.unsplash.com/photo-1559592413-7cec4d0cae2b?w=400&q=80',
    'https://images.unsplash.com/photo-1540541338287-41700207dee6?w=400&q=80',
    'https://images.unsplash.com/photo-1471506480208-91b3a4cc78be?w=400&q=80',
    'https://images.unsplash.com/photo-1583417319070-4a69db38a482?w=400&q=80',
  ];

  Future<void> _uploadSelectedPhotos() async {
    final selectedUrls = _selectedIndexes
        .where((i) => i > 0 && i <= _galleryPhotos.length)
        .map((i) => _galleryPhotos[i - 1])
        .toList();

    if (selectedUrls.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please select at least one photo')));
      return;
    }

    setState(() => _isSaving = true);
    try {
      final prefs = await SharedPreferences.getInstance();
      final userId = prefs.getString('user_id') ?? '69e735daecc54c26016bb012';
      final String baseUrl = kIsWeb ? 'http://localhost:5000' : 'http://10.0.2.2:5000';

      int successCount = 0;
      for (final url in selectedUrls) {
        final response = await http.post(
          Uri.parse('$baseUrl/api/photos'),
          headers: {'Content-Type': 'application/json'},
          body: json.encode({
            'userId': userId,
            'imageUrl': url,
            'caption': 'My photo',
          }),
        );
        if (response.statusCode == 201) successCount++;
      }

      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$successCount photo(s) uploaded successfully!')));
      Navigator.pop(context);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Upload failed: $e')));
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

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
        title: const Text('Add Photos', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        centerTitle: true,
        actions: [
          _isSaving
            ? const Center(child: Padding(padding: EdgeInsets.symmetric(horizontal: 20), child: CircularProgressIndicator(color: AppTheme.primaryColor)))
            : TextButton(
                onPressed: _uploadSelectedPhotos,
                child: const Text('DONE', style: TextStyle(color: AppTheme.primaryColor, fontWeight: FontWeight.bold)),
              )
        ],
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(2),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 2,
          mainAxisSpacing: 2,
        ),
        itemCount: _galleryPhotos.length + 1,
        itemBuilder: (context, index) {
          if (index == 0) {
            return GestureDetector(
              onTap: () {},
              child: Container(
                color: Colors.white,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Icon(Icons.camera_alt, color: AppTheme.primaryColor),
                    SizedBox(height: 4),
                    Text('Take Photo', style: TextStyle(color: AppTheme.primaryColor, fontSize: 12, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            );
          }

          final isSelected = _selectedIndexes.contains(index);
          return GestureDetector(
            onTap: () {
              setState(() {
                if (isSelected) {
                  _selectedIndexes.remove(index);
                } else {
                  _selectedIndexes.add(index);
                }
              });
            },
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.network(
                  _galleryPhotos[index - 1],
                  fit: BoxFit.cover,
                ),
                if (isSelected)
                  Container(
                    color: Colors.white.withOpacity(0.4),
                  ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: Container(
                    width: 20,
                    height: 20,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: isSelected ? AppTheme.primaryColor : Colors.transparent,
                      border: Border.all(color: Colors.white, width: 1.5),
                    ),
                    child: isSelected
                        ? const Icon(Icons.check, color: Colors.white, size: 12)
                        : null,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
