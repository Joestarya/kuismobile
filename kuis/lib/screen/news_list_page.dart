// file: lib/screen/news_list_page.dart
import 'package:flutter/material.dart';
import '../models/news_models.dart';
import 'news_detail_page.dart'; 
import 'profile_page.dart';

class NewsListPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Daftar Berita'), actions: [
        IconButton(
          icon: Icon(Icons.person),
          onPressed: () {
            Navigator.push(
              context,
                MaterialPageRoute(builder: (context) => ProfilePage()),
              );
            },
          )
        ],
      ),
      body: ListView.builder(
        itemCount: dummyNews.length,
        itemBuilder: (context, index) {
          final news = dummyNews[index];
          return InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => NewsDetailPage(news: news),
                ),
              );
            },
            child: NewsListItem(news: news),
          );
        },
      ),
    );
  }
}

class NewsListItem extends StatefulWidget {
  final NewsModel news; 
  const NewsListItem({Key? key, required this.news}) : super(key: key);

  @override
  _NewsListItemState createState() => _NewsListItemState();
}

class _NewsListItemState extends State<NewsListItem> {
  bool isAdded = false;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      child: Row(
        children: [
          Image.network(
            widget.news.image, 
            width: 100,
            height: 140,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => 
                Container(width: 100, height: 140, color: Colors.grey, child: Icon(Icons.broken_image)),
          ),
          SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(widget.news.title, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                Text('title: ${widget.news.title}'),
                SizedBox(height: 10),
                OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    backgroundColor: isAdded ? Colors.blue : Colors.white,
                    side: BorderSide(color: isAdded ? Colors.blue : Colors.grey),
                  ),
                  onPressed: () {
                    setState(() {
                      isAdded = !isAdded;
                    });
                  },
                  child: Text(
                    isAdded ? '❤️ 151' : ' ♡  150',
                    
                    style: TextStyle(color: isAdded ? Colors.white : Colors.black),
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}