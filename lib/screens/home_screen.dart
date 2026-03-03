import 'package:flutter/material.dart';
import '../models/post_data.dart';
import '../widgets/post_widget.dart';
import 'compose_screen.dart';
import 'profile_screen.dart';

class XHomePage extends StatefulWidget {
  const XHomePage({super.key});

  @override
  State<XHomePage> createState() => _XHomePageState();
}

class _XHomePageState extends State<XHomePage> {
  List<PostData> feed = List.from(dummyPosts);

  // Function to handle creating a new post from the ComposeScreen
  Future<void> _createNewPost() async {
    final Map<String, dynamic>? newPostData = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const ComposeScreen()),
    );

    if (newPostData != null) {
      setState(() {
        feed.insert(0, PostData(
          username: "xhrstnmae",
          handle: "@tinytin",
          time: "Just now",
          caption: newPostData['postContent'] ?? '',
          imageUrl: newPostData['postImage'] ?? '',
          profileUrl: 'https://image2url.com/r2/default/images/1771919943834-0ba1ef41-f512-45e6-85ed-6e6cf2e34de0.jpg',
        ));
      });
    }
  }

  // Function to show the Premium Upgrade dialog
  void _showUpgradeDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.grey[900],
        title: const Text("X Premium", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        content: const Text(
          "Subscribe to unlock premium features, longer posts, and the blue checkmark.",
          style: TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Maybe later", style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.blueAccent),
            child: const Text("Subscribe", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        body: SafeArea(
          child: NestedScrollView(
            headerSliverBuilder: (context, innerBoxIsScrolled) => [
              SliverAppBar(
                floating: true,
                pinned: true,
                backgroundColor: Colors.black.withAlpha(240),
                leading: GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const ProfileScreen()),
                    );
                  },
                  child: const Padding(
                    padding: EdgeInsets.all(10.0),
                    child: CircleAvatar(
                      backgroundImage: NetworkImage('https://image2url.com/r2/default/images/1771919943834-0ba1ef41-f512-45e6-85ed-6e6cf2e34de0.jpg'),
                    ),
                  ),
                ),
                title: const Icon(Icons.close, size: 30, color: Colors.white),
                centerTitle: true,
                actions: [
                  // Functional Upgrade Button
                  TextButton(
                    onPressed: _showUpgradeDialog,
                    child: const Text(
                      "Upgrade",
                      style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                  ),
                  // Functional 3 Dots Menu
                  PopupMenuButton<String>(
                    icon: const Icon(Icons.more_vert, color: Colors.white),
                    color: Colors.grey[900],
                    onSelected: (value) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("Selected: $value")),
                      );
                    },
                    itemBuilder: (context) => [
                      const PopupMenuItem(
                        value: "Settings",
                        child: Text("Settings and privacy", style: TextStyle(color: Colors.white)),
                      ),
                      const PopupMenuItem(
                        value: "Analytics",
                        child: Text("Analytics", style: TextStyle(color: Colors.white)),
                      ),
                      const PopupMenuItem(
                        value: "Topics",
                        child: Text("Topics", style: TextStyle(color: Colors.white)),
                      ),
                    ],
                  ),
                ],
                bottom: const TabBar(
                  indicatorColor: Colors.blueAccent,
                  indicatorSize: TabBarIndicatorSize.label,
                  indicatorWeight: 4,
                  labelColor: Colors.white,
                  unselectedLabelColor: Colors.grey,
                  labelStyle: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  unselectedLabelStyle: TextStyle(fontWeight: FontWeight.normal, fontSize: 16),
                  tabs: [
                    Tab(text: "For you"),
                    Tab(text: "Following"),
                  ],
                ),
              ),
            ],
            body: TabBarView(
              children: [
                // For You Feed
                ListView.builder(
                  padding: EdgeInsets.zero,
                  itemCount: feed.length,
                  itemBuilder: (context, index) => PostWidget(
                    data: feed[index],
                    onDelete: () {
                      setState(() {
                        feed.removeAt(index);
                      });
                    },
                  ),
                ),
                // Following Feed - Now showing actual posts!
                ListView.builder(
                  padding: EdgeInsets.zero,
                  itemCount: 1, // Showing 1 post for Following as requested
                  itemBuilder: (context, index) => PostWidget(
                    data: dummyPosts[1], // Showing a post from dummy data
                  ),
                ),
              ],
            ),
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: _createNewPost,
          backgroundColor: Colors.blueAccent,
          shape: const CircleBorder(),
          child: const Icon(Icons.add, color: Colors.white, size: 28),
        ),
      ),
    );
  }
}
