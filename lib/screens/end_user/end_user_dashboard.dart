import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../models/user.dart';
import '../../providers/auth_provider.dart';
import 'create_request_screen.dart';
import 'request_list_screen.dart';

class EndUserDashboard extends ConsumerStatefulWidget {
  final User user;

  const EndUserDashboard({super.key, required this.user});

  @override
  ConsumerState<EndUserDashboard> createState() => _EndUserDashboardState();
}

class _EndUserDashboardState extends ConsumerState<EndUserDashboard> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final List<Widget> screens = [
      RequestListScreen(userId: widget.user.id),
      CreateRequestScreen(user: widget.user),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text('Welcome, ${widget.user.name}'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => ref.read(currentUserProvider.notifier).logout(),
          ),
        ],
      ),
      body: screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.list),
            label: 'My Requests',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add),
            label: 'New Request',
          ),
        ],
      ),
    );
  }
}