import 'package:flutter/material.dart';
import '../models/post_data.dart';

class PostWidget extends StatefulWidget {
  final PostData data;
  final VoidCallback? onDelete; // Receives the delete command

  const PostWidget({super.key, required this.data, this.onDelete});

  @override
  State<PostWidget> createState() => _PostWidgetState();
}

class _PostWidgetState extends State<PostWidget> {
  void _toggleLike() {
    setState(() {
      widget.data.isLiked = !widget.data.isLiked;
      widget.data.isLiked ? widget.data.likes++ : widget.data.likes--;
    });
  }

  void _toggleRetweet() {
    setState(() {
      widget.data.isRetweeted = !widget.data.isRetweeted;
      widget.data.isRetweeted ? widget.data.retweets++ : widget.data.retweets--;
    });
  }

  void _toggleBookmark() {
    setState(() {
      widget.data.isBookmarked = !widget.data.isBookmarked;
    });
  }

  String _formatCount(int count) {
    if (count >= 1000) return '${(count / 1000).toStringAsFixed(1)}K';
    return count.toString();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.grey.withAlpha(40), width: 0.5)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(radius: 22, backgroundImage: NetworkImage(widget.data.profileUrl)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(widget.data.username, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16), overflow: TextOverflow.ellipsis),
                    ),
                    const SizedBox(width: 4),
                    const Icon(Icons.verified, color: Colors.blueAccent, size: 16),
                    const SizedBox(width: 4),
                    Text("${widget.data.handle} · ${widget.data.time}", style: const TextStyle(color: Colors.grey, fontSize: 15)),
                    const Spacer(),
                    // NEW: Functional Delete Menu!
                    PopupMenuButton<String>(
                      icon: const Icon(Icons.more_horiz, color: Colors.grey, size: 20),
                      color: Colors.grey[900],
                      onSelected: (value) {
                        if (value == 'delete' && widget.onDelete != null) {
                          widget.onDelete!();
                        }
                      },
                      itemBuilder: (BuildContext context) => [
                        const PopupMenuItem<String>(
                          value: 'delete',
                          child: Text('Delete Post', style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold)),
                        ),
                      ],
                    ),
                  ],
                ),
                Text(widget.data.caption, style: const TextStyle(fontSize: 15, height: 1.4)),
                const SizedBox(height: 12),

                if (widget.data.imageUrl.isNotEmpty) ...[
                  ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxHeight: 350),
                      child: Image.network(
                        widget.data.imageUrl,
                        fit: BoxFit.cover,
                        width: double.infinity,
                        errorBuilder: (context, error, stackTrace) => Container(
                          height: 200, color: Colors.grey.withAlpha(50),
                          child: const Center(child: Icon(Icons.broken_image, color: Colors.grey, size: 40)),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                ],

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _InteractionButton(icon: Icons.chat_bubble_outline, count: _formatCount(widget.data.replies), onTap: () {}),
                    _InteractionButton(icon: Icons.repeat, count: _formatCount(widget.data.retweets), color: widget.data.isRetweeted ? Colors.green : Colors.grey, onTap: _toggleRetweet),
                    _InteractionButton(icon: widget.data.isLiked ? Icons.favorite : Icons.favorite_border, count: _formatCount(widget.data.likes), color: widget.data.isLiked ? Colors.pink : Colors.grey, onTap: _toggleLike),
                    _InteractionButton(icon: Icons.bar_chart, count: "8K", onTap: () {}),
                    GestureDetector(
                      onTap: _toggleBookmark,
                      child: Icon(widget.data.isBookmarked ? Icons.bookmark : Icons.bookmark_border, size: 18, color: widget.data.isBookmarked ? Colors.blueAccent : Colors.grey),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _InteractionButton extends StatelessWidget {
  final IconData icon;
  final String count;
  final Color color;
  final VoidCallback onTap;

  const _InteractionButton({required this.icon, required this.count, required this.onTap, this.color = Colors.grey});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Row(
        children: [
          Icon(icon, size: 18, color: color),
          const SizedBox(width: 4),
          Text(count, style: TextStyle(color: color, fontSize: 13)),
        ],
      ),
    );
  }
}