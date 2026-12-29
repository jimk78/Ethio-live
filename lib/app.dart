
import 'package:flutter/material.dart';

class EthioLiveApp extends StatelessWidget {
  const EthioLiveApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ETHIO Live',
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF101010),
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.red,
          brightness: Brightness.dark,
        ),
      ),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int selectedIndex = 0;

  final List<Widget> pages = const [
    HomeFeed(),
    SimplePage(title: 'Explore', icon: Icons.explore),
    CreatePage(),
    SimplePage(title: 'Notifications', icon: Icons.notifications),
    SimplePage(title: 'Profile', icon: Icons.person),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF101010),
        title: const Text(
          'ETHIO Live',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.search),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.message_outlined),
          ),
        ],
      ),
      body: pages[selectedIndex],
      bottomNavigationBar: NavigationBar(
        backgroundColor: const Color(0xFF181818),
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          setState(() => selectedIndex = index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.explore_outlined),
            label: 'Explore',
          ),
          NavigationDestination(
            icon: Icon(Icons.add_circle_outline),
            label: 'Create',
          ),
          NavigationDestination(
            icon: Icon(Icons.notifications_outlined),
            label: 'Alerts',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

class HomeFeed extends StatelessWidget {
  const HomeFeed({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: const [
        Text(
          'WATCH • CREATE • CONNECT',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Colors.redAccent,
            fontSize: 17,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 20),
        VideoPlaceholder(
          title: 'Welcome to ETHIO Live',
          icon: Icons.play_circle_outline,
        ),
        SizedBox(height: 20),
        Text(
          'Discover videos',
          style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
        ),
        VideoPlaceholder(
          title: 'Your video feed will appear here',
          icon: Icons.video_library_outlined,
        ),
        VideoPlaceholder(
          title: 'Connect with your community',
          icon: Icons.people_outline,
        ),
      ],
    );
  }
}

class CreatePage extends StatelessWidget {
  const CreatePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text(
          'Create something new',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 24),
        CreateOption(
          icon: Icons.edit,
          title: 'Create Post',
          subtitle: 'Write a text post',
          onTap: () => showMessage(context, 'Create Post'),
        ),
        CreateOption(
          icon: Icons.photo,
          title: 'Upload Photo',
          subtitle: 'Share a photo',
          onTap: () => showMessage(context, 'Upload Photo'),
        ),
        CreateOption(
          icon: Icons.video_library,
          title: 'Upload Video',
          subtitle: 'Share a video',
          onTap: () => showMessage(context, 'Upload Video'),
        ),
      ],
    );
  }
}

class CreateOption extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const CreateOption({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFF202020),
      child: ListTile(
        leading: Icon(icon, color: Colors.redAccent, size: 30),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      ),
    );
  }
}

class SimplePage extends StatelessWidget {
  final String title;
  final IconData icon;

  const SimplePage({
    super.key,
    required this.title,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 60, color: Colors.redAccent),
          const SizedBox(height: 12),
          Text(title, style: const TextStyle(fontSize: 24)),
        ],
      ),
    );
  }
}

class VideoPlaceholder extends StatelessWidget {
  final String title;
  final IconData icon;

  const VideoPlaceholder({
    super.key,
    required this.title,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFF202020),
      child: ListTile(
        leading: Icon(icon, color: Colors.redAccent),
        title: Text(title),
      ),
    );
  }
}

void showMessage(BuildContext context, String title) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text('$title feature is coming soon')),
  );
}

