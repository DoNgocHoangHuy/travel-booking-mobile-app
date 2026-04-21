import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class LinkCard extends StatefulWidget {
  final String url;
  const LinkCard({required this.url});
  
  @override
  State<LinkCard> createState() => _LinkCardState();
}

class _LinkCardState extends State<LinkCard> {
  bool _isVisited = false;

  void _launchURL() async {
    final Uri url = Uri.parse(widget.url);
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
      setState(() {
        _isVisited = true;
      });
    } else {
      throw 'Could not launch $url';
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _launchURL,
      child: Container(
        padding: const EdgeInsets.all(16.0),
        color: _isVisited ? Colors.grey : Colors.blue,
        child: const Text(
          "Truy cập liên kết",
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }
}