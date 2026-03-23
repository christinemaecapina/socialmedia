import 'package:flutter/material.dart';
import '../models/post_data.dart';
import '../widgets/post_widget.dart';
import 'compose_screen.dart';
import 'bookmarks_screen.dart';
import 'profile_screen.dart';

class XHomePage extends StatefulWidget {
  const XHomePage({super.key});

  @override
  State<XHomePage> createState() => _XHomePageState();
}

class _XHomePageState extends State<XHomePage> {
  List<PostData> feed = List.from(dummyPosts);

  Future<void> _createNewPost() async {
    final Map<String, dynamic>? newPostData = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const ComposeScreen()),
    );

    if (newPostData != null) {
      setState(() {
        feed.insert(0, PostData(
          username: "tinytin",
          handle: "@tin",
          time: "Just now",
          caption: newPostData['postText'] ?? '',
          imageUrl: newPostData['postImage'] ?? '',
          profileUrl: 'https://image2url.com/r2/default/images/1771919943834-0ba1ef41-f512-45e6-85ed-6e6cf2e34de0.jpg',
        ));
      });
    }
  }

  // Slide-out Drawer Menu (X Style Sidebar)
  Widget _buildDrawer(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.black,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const ProfileScreen()));
                },
                child: const CircleAvatar(
                  radius: 28,
                  backgroundImage: NetworkImage('https://image2url.com/r2/default/images/1771919943834-0ba1ef41-f512-45e6-85ed-6e6cf2e34de0.jpg'),
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: Text("tinytin", style: TextStyle(color: Color(0xFFE7E9EA), fontSize: 18, fontWeight: FontWeight.bold)),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: Text("@tin", style: TextStyle(color: Color(0xFF71767B), fontSize: 15)),
            ),
            const SizedBox(height: 16),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                children: [
                  Text("245", style: TextStyle(color: Color(0xFFE7E9EA), fontWeight: FontWeight.bold, fontSize: 15)),
                  SizedBox(width: 4),
                  Text("Following", style: TextStyle(color: Color(0xFF71767B), fontSize: 15)),
                  SizedBox(width: 16),
                  Text("1,204", style: TextStyle(color: Color(0xFFE7E9EA), fontWeight: FontWeight.bold, fontSize: 15)),
                  SizedBox(width: 4),
                  Text("Followers", style: TextStyle(color: Color(0xFF71767B), fontSize: 15)),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  ListTile(
                    leading: const Icon(Icons.person_outline, color: Color(0xFFE7E9EA), size: 28),
                    title: const Text("Profile", style: TextStyle(color: Color(0xFFE7E9EA), fontSize: 20, fontWeight: FontWeight.bold)),
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.push(context, MaterialPageRoute(builder: (context) => const ProfileScreen()));
                    },
                  ),
                  ListTile(
                    leading: const Icon(Icons.workspace_premium_outlined, color: Color(0xFFE7E9EA), size: 28),
                    title: const Text("Premium", style: TextStyle(color: Color(0xFFE7E9EA), fontSize: 20, fontWeight: FontWeight.bold)),
                    onTap: () {},
                  ),
                  ListTile(
                    leading: const Icon(Icons.bookmark_border, color: Color(0xFFE7E9EA), size: 28),
                    title: const Text("Bookmarks", style: TextStyle(color: Color(0xFFE7E9EA), fontSize: 20, fontWeight: FontWeight.bold)),
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.push(context, MaterialPageRoute(builder: (context) => const BookmarksScreen()));
                    },
                  ),
                  ListTile(
                    leading: const Icon(Icons.list_alt, color: Color(0xFFE7E9EA), size: 28),
                    title: const Text("Lists", style: TextStyle(color: Color(0xFFE7E9EA), fontSize: 20, fontWeight: FontWeight.bold)),
                    onTap: () {},
                  ),
                  ListTile(
                    leading: const Icon(Icons.mic_none, color: Color(0xFFE7E9EA), size: 28),
                    title: const Text("Spaces", style: TextStyle(color: Color(0xFFE7E9EA), fontSize: 20, fontWeight: FontWeight.bold)),
                    onTap: () {},
                  ),
                  ListTile(
                    leading: const Icon(Icons.money, color: Color(0xFFE7E9EA), size: 28),
                    title: const Text("Monetization", style: TextStyle(color: Color(0xFFE7E9EA), fontSize: 20, fontWeight: FontWeight.bold)),
                    onTap: () {},
                  ),
                ],
              ),
            ),
            const Divider(color: Color(0xFF2F3336), thickness: 0.5),
            ListTile(
              title: const Text("Settings and Support", style: TextStyle(color: Color(0xFFE7E9EA), fontSize: 16)),
              trailing: const Icon(Icons.keyboard_arrow_down, color: Color(0xFFE7E9EA)),
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        drawer: _buildDrawer(context),
        body: SafeArea(
          child: NestedScrollView(
            headerSliverBuilder: (context, innerBoxIsScrolled) => [
              SliverAppBar(
                floating: true,
                pinned: true,
                backgroundColor: Colors.black.withOpacity(0.9), // Slightly translucent for the X scroll effect
                elevation: 0,
                leading: Builder(
                  builder: (context) => GestureDetector(
                    onTap: () => Scaffold.of(context).openDrawer(),
                    child: const Padding(
                      padding: EdgeInsets.all(10.0),
                      child: CircleAvatar(
                        backgroundImage: NetworkImage('https://image2url.com/r2/default/images/1771919943834-0ba1ef41-f512-45e6-85ed-6e6cf2e34de0.jpg'),
                      ),
                    ),
                  ),
                ),
                title: const Text("𝕏", style: TextStyle(color: Color(0xFFE7E9EA), fontSize: 32, fontWeight: FontWeight.bold)),
                centerTitle: true,
                actions: [
                  TextButton(
                    onPressed: () {},
                    child: const Text(
                      "Upgrade",
                      style: TextStyle(color: Color(0xFFE7E9EA), fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
                bottom: PreferredSize(
                  preferredSize: const Size.fromHeight(50),
                  child: Container(
                    decoration: const BoxDecoration(
                      border: Border(bottom: BorderSide(color: Color(0xFF2F3336), width: 0.5)),
                    ),
                    child: const TabBar(
                      indicatorColor: Color(0xFF1D9BF0), // X Official Blue
                      indicatorSize: TabBarIndicatorSize.label,
                      indicatorWeight: 4,
                      labelColor: Color(0xFFE7E9EA),
                      unselectedLabelColor: Color(0xFF71767B),
                      labelStyle: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                      unselectedLabelStyle: TextStyle(fontWeight: FontWeight.normal, fontSize: 16),
                      tabs: [
                        Tab(text: "For you"),
                        Tab(text: "Following"),
                      ],
                    ),
                  ),
                ),
              ),
            ],
            body: TabBarView(
              children: [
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
                ListView.builder(
                  padding: EdgeInsets.zero,
                  itemCount: 1,
                  itemBuilder: (context, index) => PostWidget(data: dummyPosts[1]),
                ),
              ],
            ),
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: _createNewPost,
          backgroundColor: const Color(0xFF1D9BF0), // X Official Blue
          shape: const CircleBorder(),
          child: const Icon(Icons.add, color: Colors.white, size: 28),
        ),
      ),
    );
  }
}