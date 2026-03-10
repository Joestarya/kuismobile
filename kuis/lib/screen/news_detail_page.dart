// file: lib/screen/movie_detail_page.dart
import 'package:flutter/material.dart';
import 'package:latihan_kuis_a/models/news_models.dart';
import 'package:url_launcher/url_launcher.dart';

class NewsDetailPage extends StatelessWidget {
  final NewsModel news;

  const NewsDetailPage({Key? key, required this.news}) : super(key: key);

  Future<void> _launchURL() async {
    final Uri url = Uri.parse(news.title); // 
    if (!await launchUrl(url)) {
      throw Exception('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(news.title)),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Image.network(
                news.image, // Sesuaikan dengan imgUrl
                height: 300,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => 
                    Container(height: 300, color: Colors.grey, child: Icon(Icons.broken_image, size: 50)),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(news.title, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  Text(news.description, style: TextStyle(fontSize: 16)),
                  Center(
                    child: ElevatedButton.icon(
                      onPressed: _launchURL,
                      icon: Icon(Icons.link),
                      label: Text('Baca Selengkapnya'),
                      style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                      ),
                    ),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}