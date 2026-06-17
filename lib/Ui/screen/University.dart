import 'package:flutter/material.dart';

// Screen A
class ScreenA extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Screen A")),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => ScreenB()),
            );
          },
          child: Text("Go to Screen B"),
        ),
      ),
    );
  }
}

// Screen B
class ScreenB extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Screen B")),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.pop(context); // back to Screen A
          },
          child: Text("Back"),
        ),
      ),
    );
  }
}

class MainScreen extends StatefulWidget {
  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  // Screens list
  final List<Widget> _screens = [HomeScreen(), SearchScreen(), ProfileScreen()];

  void _onTabTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: _screens[_currentIndex]),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: _onTabTapped,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: "Search"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}

class HmeScreen extends StatefulWidget {
  const HmeScreen({super.key});

  @override
  State<HmeScreen> createState() => _HmeScreenState();
}

class _HmeScreenState extends State<HmeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Home Screen")),
      drawer: Drawer(
        child: ListView(
          children: [
            UserAccountsDrawerHeader(
              accountName: Text("Osama"),
              accountEmail: Text("osama@gmail.com"),
              currentAccountPicture: CircleAvatar(child: Text("O")),
            ),

            ListTile(leading: Icon(Icons.home), title: Text("Home")),

            ListTile(leading: Icon(Icons.person), title: Text("Profile")),
          ],
        ),
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => ScreenA()),
            );
          },
          child: Text("Go to Screen A"),
        ),
      ),
    );
  }
}

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          Icon(Icons.logout),
          SizedBox(width: 10),
          Icon(Icons.abc),
          SizedBox(width: 10),
        ],
      ),
      body: Center(child: Text('Home Screen')),
      drawer: Drawer(
        child: ListView(
          children: [
            UserAccountsDrawerHeader(
              decoration: BoxDecoration(color: Colors.green),
              currentAccountPicture: CircleAvatar(child: Icon(Icons.person)),
              otherAccountsPictures: [
                CircleAvatar(child: Icon(Icons.person)),
                CircleAvatar(child: Icon(Icons.person_2)),
              ],
              accountName: Text('Peshawar'),
              accountEmail: Text('Peshawar@gmail.com'),
            ),
            ListTile(
              title: Text('Settings'),
              subtitle: Text('Go to settings'),
              leading: Icon(Icons.settings),
              trailing: Icon(Icons.arrow_forward_ios),
              onTap: () {
                print('tile pressed');
                Navigator.pop(context);
              },
            ),
            Divider(),
            ListTile(
              title: Text('Home'),
              subtitle: Text('Go to home'),
              leading: Icon(Icons.home),
              trailing: Icon(Icons.arrow_forward_ios),
              onTap: () {
                print('tile pressed');
                Navigator.pop(context);
              },
            ),
            Divider(color: Colors.green, thickness: 4),
            ListTile(
              title: Text('Settings', style: TextStyle(color: Colors.red)),
              leading: Icon(Icons.logout, color: Colors.red),
              onTap: () {
                print('tile pressed');
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}
