import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shimmer_animation/shimmer_animation.dart';
import 'package:news_c17_st/models/news_response.dart';
import 'package:news_c17_st/screens/widgets/article_details_bottom_sheet.dart';

class ArticleItem extends StatelessWidget {
  final Articles article;

  const ArticleItem({required this.article, super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        _showArticleDetails(context);
      },
      child: Container(
        padding: const EdgeInsets.all(12),
        margin: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          border: Border.all(color:Theme.of(context).colorScheme.secondary),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          spacing: 5,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: CachedNetworkImage(
                imageUrl: article.urlToImage ?? "",
                height: 220,
                width: double.infinity,
                fit: BoxFit.cover,
                placeholder: (context, url) => Shimmer(
                  duration: const Duration(seconds: 3),
                  interval: const Duration(seconds: 1),
                  color: Colors.white,
                  colorOpacity: 0.5,
                  enabled: true,
                  direction: const ShimmerDirection.fromLTRB(),
                  child: Container(
                    color: Colors.grey.shade300,
                    height: 220,
                    width: double.infinity,
                  ),
                ),
                errorWidget: (context, url, error) =>
                    const Center(child: Icon(Icons.error)),
              ),
            ),
            Text(
              article.title ?? "",
              maxLines: 2,
              style: GoogleFonts.inter(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.secondary,
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    "By: ${article.author ?? "Unknown"}",
                    style: GoogleFonts.inter(color: Colors.grey.shade600),
                  ),
                ),
                Text(
                  article.publishedAt?.substring(0, 10) ?? "",
                  style: GoogleFonts.inter(color: Colors.grey.shade600),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showArticleDetails(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      elevation: 0,
      builder: (context) {
        return ArticleDetailsBottomSheet(article: article);
      },
    );
  }
}
