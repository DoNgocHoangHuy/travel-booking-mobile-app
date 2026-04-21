import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart'; // Cần thêm package này trong pubspec.yaml

class LinkCardStateFull extends StatefulWidget {
  final String title;
  final String url;

  const LinkCardStateFull({
    super.key,
    required this.title,
    required this.url,
  });

  @override
  State<LinkCardStateFull> createState() => _LinkCardState();
}

class _LinkCardState extends State<LinkCardStateFull> {
  
  // Hàm xử lý logic mở trình duyệt (như trong ảnh)
  Future<void> _launchUrl(String urlString) async {
    final Uri url = Uri.parse(urlString); // Chuyển String sang Uri cho bản Flutter mới
    if (!await launchUrl(url)) {
      throw Exception('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    // Vì phần này bị che trong ảnh, mình viết mẫu một UI
    // để hiển thị Title và click vào sẽ mở Link
    return GestureDetector(
      onTap: () {
        print("CLICK ON THE LINK!!!!"); // Dòng log hiển thị trong console ảnh
        _launchUrl(widget.url);
      },
      child: Card(
        margin: const EdgeInsets.all(10),
        elevation: 4,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.title,
                style: const TextStyle(
                  fontSize: 18, 
                  fontWeight: FontWeight.bold
                ),
              ),
              const SizedBox(height: 5),
              Text(
                widget.url,
                style: const TextStyle(color: Colors.blue),
              ),
            ],
          ),
        ),
      ),
    );
  }
}