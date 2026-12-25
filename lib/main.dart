import 'package:flutter/material.dart';

void main() {
  runApp(const VibeSocialApp());
}

const Color vibeBlack = Color(0xFF090711);
const Color vibeSurface = Color(0xFF171222);
const Color vibePurple = Color(0xFF9B5CFF);
const Color vibeLightPurple = Color(0xFFC7A4FF);

class VibeSocialApp extends StatelessWidget {
  const VibeSocialApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'VIBE-Social',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: vibeBlack,
        colorScheme: const ColorScheme.dark(
          primary: vibePurple,
          secondary: vibeLightPurple,
          surface: vibeSurface,
        ),
        useMaterial3: true,
      ),
      home: const WelcomeScreen(),
    );
  }
}

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF21103D), vibeBlack, Color(0xFF100B1D)],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(28),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Spacer(),
                Container(
                  height: 112,
                  width: 112,
                  decoration: BoxDecoration(
                    color: vibePurple.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(32),
                    border: Border.all(color: vibePurple, width: 2),
                    boxShadow: [
                      BoxShadow(
                        color: vibePurple.withValues(alpha: 0.25),
                        blurRadius: 30,
                      ),
                    ],
                  ),
                  child: const Icon(Icons.play_arrow_rounded,
                      size: 76, color: Colors.white),
                ),
                const SizedBox(height: 28),
                const Text.rich(
                  TextSpan(children: [
                    TextSpan(
                      text: 'VIBE-',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 38,
                        fontWeight: FontWeight.w900,
                        letterSpacing: -1.5,
                      ),
                    ),
                    TextSpan(
                      text: 'Social',
                      style: TextStyle(
                        color: vibeLightPurple,
                        fontSize: 38,
                        fontWeight: FontWeight.w900,
                        letterSpacing: -1.5,
                      ),
                    ),
                  ]),
                ),
                const SizedBox(height: 10),
                const Text(
                  'YOUR VIBE. YOUR WORLD.',
                  style: TextStyle(
                    color: vibeLightPurple,
                    letterSpacing: 3,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
                const Spacer(),
                SizedBox(
                  width: double.infinity,
                  height: 54,
                  child: FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: vibePurple,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const AuthScreen()),
                    ),
                    child: const Text('Get started',
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold)),
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'MADE BY LOVE PEE',
                  style: TextStyle(
                    color: Colors.white70,
                    letterSpacing: 2.2,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 18),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  bool usePhone = false;
  bool isLogin = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: vibeBlack,
        title: const Text('VIBE-Social'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            const SizedBox(height: 20),
            Text(
              isLogin ? 'Welcome back!' : 'Join the VIBE',
              style: const TextStyle(
                  fontSize: 30, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 8),
            const Text('Connect, create and share your world.',
                style: TextStyle(color: Colors.white70)),
            const SizedBox(height: 28),
            SegmentedButton<bool>(
              segments: const [
                ButtonSegment(value: false, label: Text('Email')),
                ButtonSegment(value: true, label: Text('Phone')),
              ],
              selected: {usePhone},
              onSelectionChanged: (value) =>
                  setState(() => usePhone = value.first),
            ),
            const SizedBox(height: 22),
            TextField(
              keyboardType: usePhone
                  ? TextInputType.phone
                  : TextInputType.emailAddress,
              decoration: InputDecoration(
                labelText: usePhone ? 'Phone number' : 'Email address',
                prefixIcon: Icon(
                    usePhone ? Icons.phone_outlined : Icons.email_outlined),
                filled: true,
                fillColor: vibeSurface,
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14)),
              ),
            ),
            const SizedBox(height: 16),
            const TextField(
              obscureText: true,
              decoration: InputDecoration(
                labelText: 'Password',
                prefixIcon: Icon(Icons.lock_outline),
                filled: true,
                fillColor: vibeSurface,
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(14))),
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              height: 52,
              child: FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: vibePurple,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14)),
                ),
                onPressed: () => Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const MainNavigation()),
                  (route) => false,
                ),
                child: Text(isLogin ? 'Log in' : 'Create account',
                    style: const TextStyle(fontWeight: FontWeight.bold)),
              ),
            ),
            TextButton(
              onPressed: () => setState(() => isLogin = !isLogin),
              child: Text(isLogin
                  ? 'New to VIBE-Social? Create an account'
                  : 'Already have an account? Log in'),
            ),
            const SizedBox(height: 24),
            const Center(
              child: Text('MADE BY LOVE PEE',
                  style: TextStyle(
                      color: vibeLightPurple,
                      letterSpacing: 2,
                      fontSize: 11)),
            ),
          ],
        ),
      ),
    );
  }
}

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int selectedIndex = 0;

  final pages = const [
    VideoFeedScreen(),
    DiscoverScreen(),
    CreateScreen(),
    InboxScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: selectedIndex, children: pages),
      bottomNavigationBar: NavigationBar(
        backgroundColor: vibeBlack,
        indicatorColor: vibePurple.withValues(alpha: 0.25),
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) =>
            setState(() => selectedIndex = index),
        destinations: const [
          NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home),
              label: 'Home'),
          NavigationDestination(
              icon: Icon(Icons.search), label: 'Discover'),
          NavigationDestination(
              icon: Icon(Icons.add_box_outlined), label: 'Create'),
          NavigationDestination(
              icon: Icon(Icons.chat_bubble_outline), label: 'Inbox'),
          NavigationDestination(
              icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
    );
  }
}

class VideoFeedScreen extends StatefulWidget {
  const VideoFeedScreen({super.key});

  @override
  State<VideoFeedScreen> createState() => _VideoFeedScreenState();
}

class _VideoFeedScreenState extends State<VideoFeedScreen> {
  int currentVideo = 0;
  final captions = [
    'Welcome to your new VIBE. ✨',
    'Create something amazing today. 💜',
    'Share your world with everyone.',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GestureDetector(
        onVerticalDragEnd: (details) {
          setState(() {
            currentVideo = (currentVideo + 1) % captions.length;
          });
        },
        child: Stack(
          fit: StackFit.expand,
          children: [
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0xFF281348),
                    Color(0xFF100D1A),
                    Color(0xFF050408),
                  ],
                ),
              ),
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Icon(Icons.play_circle_outline,
                        size: 82, color: Colors.white70),
                    SizedBox(height: 12),
                    Text('Your video feed starts here',
                        style: TextStyle(
                            color: Colors.white70, fontSize: 16)),
                    SizedBox(height: 6),
                    Text('Video playback will be added next',
                        style: TextStyle(
                            color: vibeLightPurple, fontSize: 12)),
                  ],
                ),
              ),
            ),
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(18, 12, 18, 90),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Center(
                      child: Text('VIBE-Social',
                          style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w900,
                              color: Colors.white)),
                    ),
                    const Spacer(),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('@vibe_creator',
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold)),
                              const SizedBox(height: 8),
                              Text(captions[currentVideo],
                                  style: const TextStyle(fontSize: 15)),
                              const SizedBox(height: 8),
                              const Text('♪ Original sound - VIBE-Social',
                                  style: TextStyle(fontSize: 12)),
                            ],
                          ),
                        ),
                        const Column(
                          children: [
                            _FeedAction(
                                icon: Icons.favorite,
                                label: 'Like',
                                color: Colors.pinkAccent),
                            SizedBox(height: 18),
                            _FeedAction(
                                icon: Icons.mode_comment_outlined,
                                label: 'Comment'),
                            SizedBox(height: 18),
                            _FeedAction(
                                icon: Icons.share_outlined,
                                label: 'Share'),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FeedAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const _FeedAction({
    required this.icon,
    required this.label,
    this.color = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: color, size: 30),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(fontSize: 10)),
      ],
    );
  }
}

class DiscoverScreen extends StatelessWidget {
  const DiscoverScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const _SimplePage(
      title: 'Discover',
      message: 'Find creators and videos you love.',
      icon: Icons.explore_outlined,
    );
  }
}

class CreateScreen extends StatelessWidget {
  const CreateScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const _SimplePage(
      title: 'Create',
      message: 'Video recording and upload will be added next.',
      icon: Icons.add_circle_outline,
    );
  }
}

class InboxScreen extends StatelessWidget {
  const InboxScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const _SimplePage(
      title: 'Inbox',
      message: 'Your conversations will appear here.',
      icon: Icons.chat_bubble_outline,
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const _SimplePage(
      title: 'Your profile',
      message: 'Your creator profile will appear here.',
      icon: Icons.person_outline,
    );
  }
}

class _SimplePage extends StatelessWidget {
  final String title;
  final String message;
  final IconData icon;

  const _SimplePage({
    required this.title,
    required this.message,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 64, color: vibeLightPurple),
              const SizedBox(height: 18),
              Text(title,
                  style: const TextStyle(
                      fontSize: 26, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Text(message,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.white70)),
              const SizedBox(height: 28),
              const Text('MADE BY LOVE PEE',
                  style: TextStyle(
                      color: vibeLightPurple,
                      letterSpacing: 2,
                      fontSize: 11)),
            ],
          ),
        ),
      ),
    );
  }
}
