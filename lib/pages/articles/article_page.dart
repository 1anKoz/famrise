import 'package:famrise/shared/core/constants/famrise_color_palette.dart';
import 'package:famrise/shared/core/entities/article.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:intl/intl.dart';

class ArticlePage extends StatelessWidget {
  final Article article;

  const ArticlePage({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    final dateFormat = DateFormat('MMMM d, yyyy');
    final formattedDate = dateFormat.format(article.published);
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // App bar with image and back button
          SliverAppBar(
            expandedHeight: 250.0,
            pinned: true,
            backgroundColor: FamRiseColorPalette.blackGreySwatch[800],
            leading: IconButton(
              icon: const Icon(Icons.arrow_back,
                  color: FamRiseColorPalette.white),
              onPressed: () => Navigator.of(context).pop(),
            ),
            title: Row(
              children: [
                Text(
                  "FamRise",
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24.0,
                    shadows: [
                      Shadow(
                        offset: Offset(1.0, 1.0),
                        blurRadius: 3.0,
                        color: Color.fromARGB(255, 0, 0, 0),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12.0),
                Image.asset(
                  'assets/images/logo-white.png',
                  height: kToolbarHeight - 16,
                  fit: BoxFit.fitHeight,
                ),
              ],
            ),
            flexibleSpace: FlexibleSpaceBar(
              background: Hero(
                tag: 'article-hero-${article.id}',
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    // Article image
                    article.thumbnailUrl != null
                        ? Image.network(
                            article.thumbnailUrl!,
                            fit: BoxFit.cover,
                          )
                        : Image.asset(
                            'assets/images/logo.png',
                            fit: BoxFit.cover,
                          ),
                    // Gradient overlay for text readability
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            Colors.black.withValues(alpha: 0.7),
                          ],
                          stops: const [0.6, 1.0],
                        ),
                      ),
                    ),
                    // Title and author info at the bottom of the image
                    Positioned(
                      bottom: 16.0,
                      left: 16.0,
                      right: 16.0,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            article.title,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 24.0,
                              fontWeight: FontWeight.bold,
                              shadows: [
                                Shadow(
                                  offset: Offset(1.0, 1.0),
                                  blurRadius: 3.0,
                                  color: Color.fromARGB(255, 0, 0, 0),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Container(
              color: Colors.white,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Author info and date
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Row(
                      children: [
                        CircleAvatar(
                          backgroundColor:
                              FamRiseColorPalette.blackGreySwatch[300],
                          child: Text(
                            article.authorName[0].toUpperCase(),
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12.0),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                article.authorName,
                                style: textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                formattedDate,
                                style: textTheme.bodySmall?.copyWith(
                                  color: Colors.grey[600],
                                ),
                              ),
                            ],
                          ),
                        ),
                        // Share button
                        IconButton(
                          icon: const Icon(Icons.share),
                          onPressed: () {
                            // TODO: Implement sharing functionality
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Sharing coming soon!'),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),

                  Divider(color: Colors.grey[300], height: 1),

                  // HTML Content renderer
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Html(
                      data: article.content,
                      style: {
                        "body": Style(
                          fontSize: FontSize(16.0),
                          lineHeight: LineHeight(1.6),
                        ),
                        "h1": Style(
                          fontSize: FontSize(24.0),
                          fontWeight: FontWeight.bold,
                          margin: Margins.only(top: 16, bottom: 8),
                        ),
                        "h2": Style(
                          fontSize: FontSize(20.0),
                          fontWeight: FontWeight.bold,
                          margin: Margins.only(top: 16, bottom: 8),
                        ),
                        "h3": Style(
                          fontSize: FontSize(18.0),
                          fontWeight: FontWeight.bold,
                          margin: Margins.only(top: 16, bottom: 8),
                        ),
                        "p": Style(
                          margin: Margins.only(bottom: 8),
                        ),
                        "img": Style(
                          alignment: Alignment.center,
                          margin: Margins.symmetric(vertical: 16),
                        ),
                        "blockquote": Style(
                          margin: Margins.symmetric(vertical: 16),
                          border: Border(
                            left: BorderSide(
                              color: FamRiseColorPalette.blackGreySwatch[300]!,
                              width: 4.0,
                            ),
                          ),
                          padding: HtmlPaddings.only(left: 16),
                          fontStyle: FontStyle.italic,
                        ),
                        "a": Style(
                          color: Colors.blue,
                          textDecoration: TextDecoration.none,
                        ),
                      },
                      //   onLinkTap: (url, _, __, ___) async {
                      //     if (url != null) {
                      //       final uri = Uri.parse(url);
                      //       if (await canLaunchUrl(uri)) {
                      //         await launchUrl(uri);
                      //       }
                      //     }
                      //   },
                    ),
                  ),

                  if (article.labels != null && article.labels!.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Categories',
                            style: textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8.0),
                          Wrap(
                            spacing: 8.0,
                            runSpacing: 8.0,
                            children: article.labels!
                                .map((tag) => Chip(
                                      backgroundColor: FamRiseColorPalette
                                          .blackGreySwatch[100],
                                      label: Text(tag),
                                    ))
                                .toList(),
                          ),
                        ],
                      ),
                    ),

                  const SizedBox(height: 16.0),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
