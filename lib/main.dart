import 'package:flutter/material.dart';

void main() {
  runApp(const VibeSocialApp());
}

class VibeSocialApp extends StatefulWidget {
  const VibeSocialApp({super.key});

  @override
  State<VibeSocialApp> createState() => _VibeSocialAppState();
}

class _VibeSocialAppState extends State<VibeSocialApp> {
  ThemeMode _themeMode = ThemeMode.system;

  void _toggleTheme() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.dark
          ? ThemeMode.light
          : ThemeMode.dark;
    });
  }

  @override
  Widget build(BuildContext context) {
    const seed = Color(0xFF6750A4);
    return MaterialApp(
      title: 'VIBE-Social',
      debugShowCheckedModeBanner: false,
      themeMode: _themeMode,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: seed),
        scaffoldBackgroundColor: const Color(0xFFF8F7FC),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: seed,
          brightness: Brightness.dark,
        ),
      ),
      home: VibeHomePage(
        isDark: _themeMode == ThemeMode.dark,
        onToggleTheme: _toggleTheme,
      ),
    );
  }
}

class VibeHomePage extends StatefulWidget {
  const VibeHomePage({
    super.key,
    required this.isDark,
    required this.onToggleTheme,
  });

  final bool isDark;
  final VoidCallback onToggleTheme;

  @override
  State<VibeHomePage> createState() => _VibeHomePageState();
}

class _VibeHomePageState extends State<VibeHomePage> {
  int _selectedIndex = 0;

  static const _tabs = [
    _TabInfo('Home', Icons.home_rounded),
    _TabInfo('Discover', Icons.explore_rounded),
    _TabInfo('Create', Icons.add_box_rounded),
    _TabInfo('Inbox', Icons.chat_bubble_rounded),
    _TabInfo('Profile', Icons.person_rounded),
  ];

  @override
  Widget build(BuildContext context) {
    final tab = _tabs[_selectedIndex];
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'VIBE-Social',
          style: TextStyle(fontWeight: FontWeight.w800, letterSpacing: -0.5),
        ),
        actions: [
          IconButton(
            tooltip: widget.isDark ? 'Switch to light mode' : 'Switch to dark mode',
            onPressed: widget.onToggleTheme,
            icon: Icon(widget.isDark ? Icons.light_mode : Icons.dark_mode),
          ),
          const SizedBox(width: 6),
        ],
      ),
      body: _selectedIndex == 0
          ? const _HomeFeed()
          : _PlaceholderPage(title: tab.label, icon: tab.icon),
      floatingActionButton: _selectedIndex == 0
          ? FloatingActionButton(
              onPressed: () => setState(() => _selectedIndex = 2),
              child: const Icon(Icons.add),
            )
          : null,
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) =>
            setState(() => _selectedIndex = index),
        destinations: _tabs
            .map((tab) => NavigationDestination(
                  icon: Icon(tab.icon),
                  label: tab.label,
                ))
            .toList(),
      ),
    );
  }
}

class _HomeFeed extends StatelessWidget {
  const _HomeFeed();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
      children: [
        Text(
          'Your world. Your people. Your VIBE.',
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w800,
              ),
        ),
        const SizedBox(height: 6),
        Text(
          'Connect, share videos, discover music and create together.',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
        ),
        const SizedBox(height: 20),
        SizedBox(
          height: 94,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: const [
              _StoryBubble(label: 'Your story', icon: Icons.add),
              _StoryBubble(label: 'Music', icon: Icons.music_note),
              _StoryBubble(label: 'Creators', icon: Icons.people_alt),
              _StoryBubble(label: 'Live', icon: Icons.wifi_tethering),
              _StoryBubble(label: 'Friends', icon: Icons.favorite),
            ],
          ),
        ),
        const SizedBox(height: 18),
        const _PostCard(
          name: 'VIBE-Social',
          handle: '@vibesocial',
          caption: 'Welcome to a new place to connect and share your creativity.',
          icon: Icons.graphic_eq,
          tag: 'Welcome post',
        ),
        const SizedBox(height: 14),
        const _PostCard(
          name: 'Creator spotlight',
          handle: '@creators',
          caption: 'Your next favourite song, video or creator could be one post away.',
          icon: Icons.play_circle_fill_rounded,
          tag: 'Discover',
        ),
      ],
    );
  }
}

class _StoryBubble extends StatelessWidget {
  const _StoryBubble({required this.label, required this.icon});
  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(right: 16),
      child: Column(
        children: [
          CircleAvatar(
            radius: 29,
            backgroundColor: scheme.primaryContainer,
            child: Icon(icon, color: scheme.onPrimaryContainer, size: 27),
          ),
          const SizedBox(height: 7),
          Text(label, style: Theme.of(context).textTheme.labelSmall),
        ],
      ),
    );
  }
}

class _PostCard extends StatelessWidget {
  const _PostCard({
    required this.name,
    required this.handle,
    required this.caption,
    required this.icon,
    required this.tag,
  });

  final String name;
  final String handle;
  final String caption;
  final IconData icon;
  final String tag;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: scheme.secondaryContainer,
                  child: Icon(Icons.person, color: scheme.onSecondaryContainer),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(name, style: const TextStyle(fontWeight: FontWeight.w700)),
                      Text(handle, style: Theme.of(context).textTheme.bodySmall),
                    ],
                  ),
                ),
                const Icon(Icons.more_horiz),
              ],
            ),
            const SizedBox(height: 14),
            Text(caption),
            const SizedBox(height: 14),
            Container(
              height: 170,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                gradient: LinearGradient(
                  colors: [scheme.primaryContainer, scheme.tertiaryContainer],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(icon, size: 48, color: scheme.onPrimaryContainer),
                  const SizedBox(height: 8),
                  Text(tag, style: TextStyle(
                    color: scheme.onPrimaryContainer,
                    fontWeight: FontWeight.w700,
                  )),
                ],
              ),
            ),
            const SizedBox(height: 12),
            const Row(
              children: [
                Icon(Icons.favorite_border, size: 21),
                SizedBox(width: 6),
                Text('Like'),
                SizedBox(width: 22),
                Icon(Icons.mode_comment_outlined, size: 21),
                SizedBox(width: 6),
                Text('Comment'),
                Spacer(),
                Icon(Icons.share_outlined, size: 21),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _PlaceholderPage extends StatelessWidget {
  const _PlaceholderPage({required this.title, required this.icon});
  final String title;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 54, color: Theme.of(context).colorScheme.primary),
          const SizedBox(height: 12),
          Text(title, style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 6),
          const Text('This section is part of the VIBE-Social build plan.'),
        ],
      ),
    );
  }
}

class _TabInfo {
  const _TabInfo(this.label, this.icon);
  final String label;
  final IconData icon;
}
