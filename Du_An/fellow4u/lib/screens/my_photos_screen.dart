import 'package:flutter/material.dart';
import '../constants/api_constants.dart';
import '../services/api_service.dart';
import '../services/user_service.dart';

class MyPhotosScreen extends StatefulWidget {
  const MyPhotosScreen({Key? key}) : super(key: key);

  @override
  State<MyPhotosScreen> createState() => _MyPhotosScreenState();
}

class _MyPhotosScreenState extends State<MyPhotosScreen> {
  List<dynamic> _photos = [];
  bool _isLoading = true;

  final _api = ApiService();
  final _userService = UserService();

  @override
  void initState() {
    super.initState();
    _fetchPhotos();
  }

  Future<void> _fetchPhotos() async {
    try {
      final userId = await _userService.getUserId();
      final data = await _api.get(
        ApiConstants.photos,
        queryParams: {'userId': userId},
      );
      if (mounted) {
        setState(() {
          _photos = List<dynamic>.from(data ?? []);
          _isLoading = false;
        });
      }
    } on ApiException catch (e) {
      debugPrint('Photos fetch error: ${e.message}');
      if (mounted) setState(() => _isLoading = false);
    } catch (e) {
      debugPrint('Photos fetch error: $e');
      if (mounted) setState(() => _isLoading = false);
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
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('My Photos', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: _isLoading 
        ? const Center(child: CircularProgressIndicator())
        : GridView.builder(
            padding: const EdgeInsets.all(2),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 2,
              mainAxisSpacing: 2,
            ),
            itemCount: _photos.length + 1,
            itemBuilder: (context, index) {
              if (index == 0) {
                return GestureDetector(
                  onTap: () {
                    Navigator.pushNamed(context, '/add_photos').then((result) {
                      if (result == true) {
                        _fetchPhotos();
                      }
                    });
                  },
                  child: Container(
                    color: Colors.teal.shade50,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Icon(Icons.add, color: Colors.teal),
                        SizedBox(height: 4),
                        Text('Add Photos', style: TextStyle(color: Colors.teal, fontSize: 12, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                );
              }
              final photo = _photos[index - 1];
              return Image.network(
                photo['imageUrl']?.toString() ?? 'https://images.unsplash.com/photo-1522204523234-8729aa6e3d5f?w=400&q=80',
                fit: BoxFit.cover,
              );
            },
          ),
    );
  }
}

