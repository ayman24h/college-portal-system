import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../data/models/content_item_model.dart';
import '../cubit/content_cubit.dart';

class ContentListItem extends StatelessWidget {
  final ContentItemModel item;
  final int index;

  const ContentListItem({super.key, required this.item, this.index = 1});

  // Updated with your real machine IPv4 Address and backend server port
  static const String baseUrl = 'http://192.168.0.164:8000';

  IconData get _icon {
    switch (item.contentType.toLowerCase()) {
      case 'assignment':
        return Icons.assignment_outlined;
      case 'document':
      case 'pdf':
        return Icons.picture_as_pdf_outlined;
      case 'link':
      case 'external_link':
        return Icons.link;
      case 'video':
        return Icons.play_arrow_rounded;
      default:
        return Icons.insert_drive_file_outlined;
    }
  }

  String? _getValidUrl() {
    String? rawUrl = item.fileUrl ?? item.externalUrl;
    if (rawUrl == null || rawUrl.isEmpty) return null;

    if (rawUrl.startsWith('http://') || rawUrl.startsWith('https://')) {
      return rawUrl;
    }

    final cleanBase = baseUrl.endsWith('/')
        ? baseUrl.substring(0, baseUrl.length - 1)
        : baseUrl;
    final cleanPath = rawUrl.startsWith('/') ? rawUrl : '/$rawUrl';

    return '$cleanBase$cleanPath';
  }

  Future<void> _launchURL(BuildContext context) async {
    final urlString = _getValidUrl();

    if (urlString == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No URL available for this content')),
      );
      return;
    }

    final Uri url = Uri.parse(urlString);
    try {
      // Using externalApplication mode to force launching in native Chrome/Safari
      await launchUrl(url, mode: LaunchMode.externalApplication);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not open file location: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isVideo = item.contentType.toLowerCase() == 'video';

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          // Left rounded icon container
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: isVideo
                  ? Colors.red.withOpacity(0.08)
                  : Colors.blue.withOpacity(0.08),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              _icon,
              color: isVideo ? Colors.red[400] : Colors.blue[400],
              size: 22,
            ),
          ),
          const SizedBox(width: 14),

          // Content Titles and specific trigger buttons
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title.isEmpty ? 'Untitled' : item.title,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 4),

                // Only this text wrapper responds to link/file launching
                GestureDetector(
                  onTap: () => _launchURL(context),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        isVideo
                            ? Icons.open_in_new_rounded
                            : Icons.file_download_outlined,
                        size: 14,
                        color: Colors.blue[600],
                      ),
                      const SizedBox(width: 4),
                      Text(
                        isVideo ? 'Open Link' : 'Download PDF',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.blue[600],
                          fontWeight: FontWeight.bold,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Completion selection indicator (Updates upper total/completed state on trigger)
          GestureDetector(
            onTap: () {
              context.read<ContentCubit>().toggleContentCompletion(
                item.weekId,
                item.id,
              );
            },
            child: Container(
              padding: const EdgeInsets.all(4),
              child: item.isCompleted
                  ? const Icon(Icons.check_circle, color: Colors.blue, size: 24)
                  : Icon(
                      Icons.radio_button_unchecked,
                      color: Colors.grey[300],
                      size: 24,
                    ),
            ),
          ),
        ],
      ),
    );
  }
}
