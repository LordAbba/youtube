import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'YouTube Redesign',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFFF0000)),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const YouTubeHome(),
    );
  }
}


class VideoItem {
  final String title;
  final String channel;
  final String views;
  final String timeAgo;
  final String duration;
  final String tag;
  final String thumbnailUrl;
  final bool verified;

  const VideoItem({
    required this.title,
    required this.channel,
    required this.views,
    required this.timeAgo,
    required this.duration,
    required this.tag,
    required this.thumbnailUrl,
    required this.verified,
  });
}

const _videos = [
  VideoItem(
    title: '5 Setup Rumahan Yang Bisa Kalian Tiru! | #SetupShowOFF 2019',
    channel: 'Gaptech.id',
    views: '386K',
    timeAgo: '1 year ago',
    duration: '6:35',
    tag: '#SetupShowOff',
    thumbnailUrl: 'https://images.unsplash.com/photo-1593508512255-86ab42a8e620?w=400&h=220&fit=crop',
    verified: true,
  ),
  VideoItem(
    title: 'Highlights | Manchester United 5-0 RB Leipzig | UEFA Champions League',
    channel: 'Manchester United',
    views: '341K',
    timeAgo: '2 days ago',
    duration: '2:27',
    tag: 'HIGHLIGHTS',
    thumbnailUrl: 'https://images.unsplash.com/photo-1522778119026-d647f0596c20?w=400&h=220&fit=crop',
    verified: false,
  ),
  VideoItem(
    title: '5 Setup Dual Monitor Mantan Mantap | Setup Show',
    channel: 'Gaptech.id',
    views: '341K',
    timeAgo: '1 month ago',
    duration: '2:27',
    tag: '#SetupShowOff',
    thumbnailUrl: 'https://images.unsplash.com/photo-1547394765-185e1e68f34e?w=400&h=220&fit=crop',
    verified: true,
  ),
];

const _categories = ['All', 'Adobe XD', 'Football', '3D Modeling', 'Gaming', 'Tech'];


class YouTubeHome extends StatefulWidget {
  const YouTubeHome({super.key});

  @override
  State<YouTubeHome> createState() => _YouTubeHomeState();
}

class _YouTubeHomeState extends State<YouTubeHome> {
  int _currentIndex = 0;
  String _selectedCategory = 'All';

  
  Widget _buildHomePage() {
    return Column(
      children: [
        // Category chips
        SizedBox(
          height: 48,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            itemCount: _categories.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              final cat = _categories[index];
              final isSelected = cat == _selectedCategory;
              return GestureDetector(
                onTap: () => setState(() => _selectedCategory = cat),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  decoration: BoxDecoration(
                    color: isSelected ? const Color(0xFFFF0000) : const Color(0xFFF2F2F2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    cat,
                    style: TextStyle(
                      color: isSelected ? Colors.white : Colors.black87,
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                  ),
                ),
              );
            },
          ),
        ),

        
        Expanded(
          child: ListView.separated(
            itemCount: _videos.length,
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemBuilder: (context, index) => VideoCard(video: _videos[index]),
          ),
        ),
      ],
    );
  }

  Widget _buildPlaceholder(String label, IconData icon) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 64, color: Colors.grey[300]),
          const SizedBox(height: 12),
          Text(label, style: TextStyle(color: Colors.grey[400], fontSize: 16)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      _buildHomePage(),
      _buildPlaceholder('Explore', Icons.explore_outlined),
      _buildPlaceholder('Subscriptions', Icons.people_outline),
      _buildPlaceholder('Library', Icons.video_library_outlined),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F9),

      
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        shadowColor: Colors.black12,
        titleSpacing: 16,
        title: Row(
          children: [
            Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: const Color(0xFFFF0000),
                borderRadius: BorderRadius.circular(6),
              ),
              child: const Icon(Icons.play_arrow, color: Colors.white, size: 18),
            ),
            const SizedBox(width: 6),
            const Text(
              'YouTube',
              style: TextStyle(
                fontWeight: FontWeight.w900,
                fontSize: 17,
                color: Color(0xFF0F0F0F),
                letterSpacing: -0.5,
              ),
            ),
          ],
        ),
        actions: [
          
          GestureDetector(
            onTap: () {},
            child: Container(
              margin: const EdgeInsets.symmetric(vertical: 10),
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: const Color(0xFFF2F2F2),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  const Icon(Icons.search, color: Colors.grey, size: 18),
                  const SizedBox(width: 4),
                  Text('Search', style: TextStyle(color: Colors.grey[500], fontSize: 13)),
                ],
              ),
            ),
          ),
          const SizedBox(width: 8),
          const Icon(Icons.notifications_none, color: Colors.black87),
          const SizedBox(width: 8),
          CircleAvatar(radius: 15, backgroundColor: Color(0xFFFF0000), child: const Text('A', style: TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold))),
          const SizedBox(width: 16),
        ],
      ),

      
      body: pages[_currentIndex],

      
      extendBody: true,
      bottomNavigationBar: _CustomBottomNav(
        currentIndex: _currentIndex,
        onTap: (i) {
          if (i == -1) {
            // + button tapped
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Create tapped!'), duration: Duration(seconds: 1)),
            );
            return;
          }
          setState(() => _currentIndex = i);
        },
      ),
    );
  }
}


class _CustomBottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const _CustomBottomNav({required this.currentIndex, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 80, 
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          
          Positioned.fill(
            child: CustomPaint(
              painter: _NavBarPainter(),
              child: Container(), 
            ),
          ),

          
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            top: 16, 
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _NavItem(icon: Icons.home_rounded, label: 'Home', isActive: currentIndex == 0, onTap: () => onTap(0)),
                _NavItem(icon: Icons.explore_outlined, label: 'Explore', isActive: currentIndex == 1, onTap: () => onTap(1)),

                
                const SizedBox(width: 64),

                _NavItem(icon: Icons.people_outline, label: 'Subscriptions', isActive: currentIndex == 2, onTap: () => onTap(2)),
                _NavItem(icon: Icons.video_library_outlined, label: 'Library', isActive: currentIndex == 3, onTap: () => onTap(3)),
              ],
            ),
          ),

          
          Positioned(
            top: -22,
            left: 0,
            right: 0,
            child: Center(
              child: GestureDetector(
                onTap: () => onTap(-1),
                child: Container(
                  width: 54,
                  height: 54,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFFFF4444), Color(0xFFCC0000)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFFFF0000).withOpacity(0.5),
                        blurRadius: 16,
                        offset: const Offset(0, 6),
                      ),
                      BoxShadow(
                        color: Colors.black.withOpacity(0.15),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: const Icon(Icons.add, color: Colors.white, size: 28),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// CUSTOM PAINTER — draws the arch/notch shape
// ─────────────────────────────────────────────
class _NavBarPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    final shadowPaint = Paint()
      ..color = Colors.black.withOpacity(0.08)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8);

    final path = Path();

    const notchRadius = 36.0; // radius of the curved notch
    final centerX = size.width / 2;
    const archTop = 0.0; // where the arch starts from the top of this widget

    // Start top-left
    path.moveTo(0, archTop + 16);

    // Left side top edge → curve into notch
    path.lineTo(centerX - notchRadius - 16, archTop + 16);

    // Left outer curve of the notch (going up and inward)
    path.quadraticBezierTo(
      centerX - notchRadius,
      archTop + 16,           // control point
      centerX - notchRadius + 4,
      archTop + 4,            // end point curves up
    );

    // The arc at the top of the notch (the U-shape)
    path.arcToPoint(
      Offset(centerX + notchRadius - 4, archTop + 4),
      radius: const Radius.circular(notchRadius),
      clockwise: false,
    );

    // Right outer curve back to top edge
    path.quadraticBezierTo(
      centerX + notchRadius,
      archTop + 16,
      centerX + notchRadius + 16,
      archTop + 16,
    );

    // Continue right edge and close
    path.lineTo(size.width, archTop + 16);
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();

    // Draw shadow first, then the white fill
    canvas.drawPath(path, shadowPaint);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_NavBarPainter oldDelegate) => false;
}

// ─────────────────────────────────────────────
// NAV ITEM WIDGET
// ─────────────────────────────────────────────
class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        transform: isActive
            ? (Matrix4.identity()..translate(0.0, -3.0))
            : Matrix4.identity(),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 22,
              color: isActive ? const Color(0xFFFF0000) : const Color(0xFF909090),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(
                fontSize: 10,
                fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
                color: isActive ? const Color(0xFFFF0000) : const Color(0xFF909090),
              ),
            ),
            // Active dot indicator
            if (isActive)
              Container(
                margin: const EdgeInsets.only(top: 2),
                width: 4,
                height: 4,
                decoration: const BoxDecoration(
                  color: Color(0xFFFF0000),
                  shape: BoxShape.circle,
                ),
              )
            else
              const SizedBox(height: 6), // keep consistent height
          ],
        ),
      ),
    );
  }
}


class VideoCard extends StatelessWidget {
  final VideoItem video;
  const VideoCard({super.key, required this.video});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Thumbnail
          Stack(
            children: [
              Image.network(
                video.thumbnailUrl,
                height: 195,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  height: 195,
                  color: Colors.grey[200],
                  child: const Icon(Icons.broken_image, color: Colors.grey, size: 48),
                ),
              ),
              // Tag badge
              Positioned(
                top: 10,
                left: 10,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: video.tag == 'HIGHLIGHTS'
                        ? const Color(0xFFFF0000)
                        : const Color(0xDDFF0000),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    video.tag,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.3,
                    ),
                  ),
                ),
              ),
              // View count
              Positioned(
                top: 10,
                right: 10,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.7),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    '${video.views}',
                    style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
              // Duration
              Positioned(
                bottom: 8,
                right: 8,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.85),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    video.duration,
                    style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w700),
                  ),
                ),
              ),
            ],
          ),

          // Info row
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 10, 14, 12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Channel avatar
                CircleAvatar(
                  radius: 18,
                  backgroundColor: const Color(0xFFFF0000),
                  child: Text(
                    video.channel[0],
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(width: 10),
                // Title + metadata
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        video.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF0F0F0F),
                          height: 1.4,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Text(video.channel, style: const TextStyle(fontSize: 12, color: Color(0xFF606060))),
                          if (video.verified) ...[
                            const SizedBox(width: 4),
                            const Icon(Icons.check_circle, size: 12, color: Color(0xFFFF0000)),
                          ],
                          Text(
                            ' • ${video.timeAgo}',
                            style: const TextStyle(fontSize: 12, color: Color(0xFF606060)),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                // More button
                const Icon(Icons.more_vert, color: Colors.grey, size: 18),
              ],
            ),
          ),
        ],
      ),
    );
  }
}