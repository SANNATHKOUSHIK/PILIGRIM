
import 'package:flutter/material.dart';

// --- Data Models ---
enum PostSortOption { newest, popular, unanswered }

class Post {
  final String id;
  final String author;
  final String timestamp;
  final String content;
  int upvotes;
  int comments;
  int shares;

  Post({
    required this.id,
    required this.author,
    required this.timestamp,
    required this.content,
    this.upvotes = 0,
    this.comments = 0,
    this.shares = 0,
  });
}

// --- Main Screen ---
class CommunityEmergencyScreen extends StatefulWidget {
  const CommunityEmergencyScreen({super.key});

  @override
  State<CommunityEmergencyScreen> createState() => _CommunityEmergencyScreenState();
}

class _CommunityEmergencyScreenState extends State<CommunityEmergencyScreen> {
  PostSortOption _currentSortOption = PostSortOption.newest;
  final TextEditingController _searchController = TextEditingController();

  // --- Dummy Data ---
  final List<Post> _allPosts = [
    Post(id: '1', author: 'Pilgrim_Journey', timestamp: '2 hours ago', content: 'Any tips for first-time visitors to Tirupati Balaji Temple?', upvotes: 25, comments: 7, shares: 2),
    Post(id: '2', author: 'Devotee_Ramesh', timestamp: '1 day ago', content: 'Best time to visit Vaishno Devi to avoid crowds?', upvotes: 18, comments: 12, shares: 1),
    Post(id: '3', author: 'Spiritual_Seeker', timestamp: '3 days ago', content: 'Looking for recommendations for ashrams near Rishikesh.', upvotes: 30, comments: 5, shares: 3),
    Post(id: '4', author: 'Travel_Guru', timestamp: '5 days ago', content: 'Share your experiences with booking accommodation through the app!', upvotes: 10, comments: 3, shares: 0),
  ];

  List<Post> _getSortedAndFilteredPosts() {
    List<Post> posts = List.from(_allPosts); // Create a mutable copy

    // Filter by search query
    if (_searchController.text.isNotEmpty) {
      posts = posts.where((post) =>
          post.content.toLowerCase().contains(_searchController.text.toLowerCase()) ||
          post.author.toLowerCase().contains(_searchController.text.toLowerCase())
      ).toList();
    }

    // Sort
    switch (_currentSortOption) {
      case PostSortOption.newest:
        posts.sort((a, b) => b.timestamp.compareTo(a.timestamp));
        break;
      case PostSortOption.popular:
        posts.sort((a, b) => b.upvotes.compareTo(a.upvotes));
        break;
      case PostSortOption.unanswered:
        posts.sort((a, b) => a.comments.compareTo(b.comments));
        break;
    }
    return posts;
  }

  @override
  Widget build(BuildContext context) {
    final sortedPosts = _getSortedAndFilteredPosts();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Community'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add_comment_outlined),
            onPressed: () { /* TODO: Navigate to create new post screen */ },
            tooltip: 'Create New Post',
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Emergency SOS Card
            Card(
              color: Colors.red.withOpacity(0.1),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.0)),
              child: ListTile(
                leading: const Icon(Icons.sos, color: Colors.red, size: 40),
                title: const Text(
                  'Emergency SOS',
                  style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 18),
                ),
                subtitle: const Text('Quick dial & share live location'),
                onTap: () { /* TODO: Implement SOS functionality */ },
              ),
            ),
            const SizedBox(height: 24),

            // Safety & Advisories Card
            _buildSectionCard(
              title: 'Safety & Advisories',
              children: [
                ListTile(
                  leading: const Icon(Icons.security_outlined, color: Colors.orange),
                  title: const Text('Travel Advisories'),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () {},
                ),
                const Divider(),
                ListTile(
                  leading: const Icon(Icons.health_and_safety_outlined, color: Colors.orange),
                  title: const Text('Health & Safety Guidelines'),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () {},
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Community Discussion Header
            Text('Pilgrim Discussion Board', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),

            // Search Bar
            TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search within community...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                          setState(() {});
                        },
                      )
                    : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30.0),
                ),
              ),
              onChanged: (value) => setState(() {}), // Rebuild on text change for filtering
            ),
            const SizedBox(height: 16),

            // Sort Options
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Sort by:', style: TextStyle(fontSize: 16)),
                DropdownButton<PostSortOption>(
                  value: _currentSortOption,
                  icon: const Icon(Icons.arrow_drop_down),
                  onChanged: (PostSortOption? newValue) {
                    if (newValue != null) {
                      setState(() {
                        _currentSortOption = newValue;
                      });
                    }
                  },
                  items: PostSortOption.values.map<DropdownMenuItem<PostSortOption>>((PostSortOption value) {
                    return DropdownMenuItem<PostSortOption>(
                      value: value,
                      child: Text(value.name[0].toUpperCase() + value.name.substring(1)),
                    );
                  }).toList(),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Discussion Feed
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: sortedPosts.length,
              itemBuilder: (context, index) {
                return PostCard(post: sortedPosts[index]);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionCard({required String title, required List<Widget> children}) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16.0),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.0)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const Divider(height: 24),
            ...children,
          ],
        ),
      ),
    );
  }
}

// --- Post Card Widget ---
class PostCard extends StatelessWidget {
  final Post post;

  const PostCard({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16.0),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.0)),
      child: InkWell(
        onTap: () { /* TODO: Navigate to full discussion thread */ },
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const CircleAvatar(
                    radius: 18,
                    backgroundColor: Colors.orange,
                    child: Icon(Icons.person, size: 18, color: Colors.white),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    post.author,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const Spacer(),
                  Text(
                    post.timestamp,
                    style: const TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                post.content,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 15),
              ),
              const Divider(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      IconButton(icon: const Icon(Icons.thumb_up_alt_outlined), onPressed: () {}),
                      Text('${post.upvotes}'),
                      const SizedBox(width: 16),
                      IconButton(icon: const Icon(Icons.comment_outlined), onPressed: () {}),
                      Text('${post.comments}'),
                    ],
                  ),
                  IconButton(icon: const Icon(Icons.share_outlined), onPressed: () {}),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
