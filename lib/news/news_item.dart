import 'package:flutter/material.dart';
import 'package:stockmarket/news/news_model.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'package:url_launcher/url_launcher.dart';

// Widget to display a news article
class NewsItem extends StatelessWidget {
  final NewsArticle article;

  const NewsItem({super.key, required this.article});

  // Function to launch the url of the article
  void _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      throw 'Could not launch $url';
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      // onTap to launch the url of the article
      onTap: () => _launchUrl(article.url),
      child: Container(
        padding: const EdgeInsets.all(12),
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Left side: Image
            // ClipRRect to make the image rounded
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              // Image.network to display the image
              child: Image.network(
                article.bannerImage,
                width: 100,
                height: 90,
                fit: BoxFit.cover,
                errorBuilder:
                    (context, error, stackTrace) => Container(
                      width: 100,
                      height: 100,
                      color: Colors.grey[300],
                      child: const Icon(Icons.broken_image),
                    ),
              ),
            ),

            const SizedBox(width: 12),

            // Right side: Text info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Topic
                  Text(
                    // If article topic is not empty, show the first topic available; else return 'General'
                    article.topics.isNotEmpty
                        ? article.topics.first
                        : 'General',
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF859292),
                    ),
                  ),
                  const SizedBox(height: 4),

                  // Titles
                  Text(
                    article.title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 6),

                  // Time ago and Source
                  Row(
                    children: [
                      Text(
                        timeago.format(article.timePublished),
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF859292),
                        ),
                      ),
                      const Text(" · "),
                      Flexible(
                        child: Text(
                          article.source,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFF859292),
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
