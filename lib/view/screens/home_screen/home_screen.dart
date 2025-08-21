import 'package:flutter/material.dart';
import '../../../../task_model/task_model.dart';
import '../add_task_screen/add_task_screen.dart';
import '../add_task_screen/task_details_screen/task_details_screen.dart';
import '../profile_screen/profile_screen.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  final List<Task> _tasks = [
    Task(title: 'Design Landing Page Header', description: 'Create a clean, responsive header section with logo...', isCompleted: true),
    Task(title: 'Develop Onboarding Screens', description: 'Design a 3-step onboarding flow...', isCompleted: false),
    Task(title: 'Organize Task Card Components', description: 'Build reusable task card UI elements...', isCompleted: false),
  ];

  // এখানে আমরা প্রতিটি স্ক্রিনকে একটি লিস্টে রাখছি
  // _screens[0] = My Tasks
  // _screens[1] = Add Task
  // _screens[2] = Profile
  late final List<Widget> _screens = [
    _buildMyTasksScreen(), // এটি My Tasks-এর UI
    const AddTaskScreen(), // এটি Add Task-এর UI
    const ProfileScreen(), // এটি Profile-এর UI
  ];

  // যখন BottomNavigationBar-এ ক্লিক করা হবে, তখন এই ফাংশনটি কাজ করবে
  void _onItemTapped(int index) {
    if (index == 1) { // 'Add Task' বাটনে ক্লিক করলে
      _navigateToAddScreen();
    } else {
      setState(() {
        _selectedIndex = index;
      });
    }
  }

  void _navigateToAddScreen() async {
    final newTask = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AddTaskScreen()),
    );
    if (newTask != null && newTask is Task) {
      setState(() {
        _tasks.add(newTask);
      });
    }
  }

  void _navigateToDetailsScreen(Task task) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => TaskDetailsScreen(
          task: task,
          onDelete: (deletedTask) {
            setState(() {
              _tasks.remove(deletedTask);
            });
            Navigator.pop(context);
          },
          onEdit: (updatedTask) {
            setState(() {
              final index = _tasks.indexOf(task);
              if (index != -1) {
                _tasks[index] = updatedTask;
              }
            });
            Navigator.pop(context);
          },
        ),
      ),
    );
  }

  // এই ফাংশনটি My Tasks স্ক্রিনের মূল UI তৈরি করবে
  Widget _buildMyTasksScreen() {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 50),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(),
          const SizedBox(height: 30),
          _buildMyTasksHeading(),
          const SizedBox(height: 10),
          _buildTaskList(),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _buildScreenContent(), // এখানে আমরা নির্বাচিত স্ক্রিনের কন্টেন্ট দেখাচ্ছি
      bottomNavigationBar: _buildBottomNavigationBar(),
    );
  }

  Widget _buildScreenContent() {
    // এখানে আমরা চেক করছি কোন স্ক্রিন দেখাতে হবে
    if (_selectedIndex == 0) {
      return _buildMyTasksScreen();
    } else if (_selectedIndex == 1) {
      return const AddTaskScreen();
    } else {
      return const ProfileScreen();
    }
  }

  // বাকি ফাংশনগুলো আগের মতোই থাকবে
  Widget _buildHeader() {
    return const Row(
      children: [
        CircleAvatar(radius: 25, backgroundImage: NetworkImage('https://scontent.fdac68-2.fna.fbcdn.net/v/t39.30808-6/513907537_1467870827966579_4041861317215474499_n.jpg?_nc_cat=101&ccb=1-7&_nc_sid=6ee11a&_nc_eui2=AeEDPGz4q6NhONZg62PgdANKg2kEYSeoj_uDaQRhJ6iP-8MKcbqzBd3lIR18O9i39pAkc92Ql41bFq-lt7Uk1LO2&_nc_ohc=-cCOFyDOfaIQ7kNvwE2UMCh&_nc_oc=AdkCtXPX23YV_JQiiLBgmdsC2vaR2SSRLrT6Bo7tgEMHAjeMSa8cl9xKW4MVRAl0ZUc&_nc_zt=23&_nc_ht=scontent.fdac68-2.fna&_nc_gid=EKGClQ1PkAdouN80fF1oZA&oh=00_AfU7POEdoVJeV27kwBxB9SRAlxXacPtQuhJJGOEkUzK7yg&oe=68AAA3D3')),
        SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Hello Mojahid', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Text('Welcome to Task Manager', style: TextStyle(fontSize: 14, color: Colors.grey)),
          ],
        ),
      ],
    );
  }

  Widget _buildMyTasksHeading() {
    return const Text('My Tasks', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold));
  }

  Widget _buildTaskList() {
    return Column(
      children: _tasks.map((task) {
        return GestureDetector(
          onTap: () => _navigateToDetailsScreen(task),
          child: _buildTaskCard(task),
        );
      }).toList(),
    );
  }

  Widget _buildTaskCard(Task task) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.1), spreadRadius: 1, blurRadius: 5)],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: task.isCompleted ? Colors.lightGreen.withOpacity(0.1) : Colors.orange.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(Icons.assignment, color: task.isCompleted ? Colors.lightGreen : Colors.orange),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(task.title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text(task.description, style: TextStyle(fontSize: 12, color: Colors.grey[600]), maxLines: 2, overflow: TextOverflow.ellipsis),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNavigationBar() {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(topLeft: Radius.circular(25), topRight: Radius.circular(25)),
        boxShadow: [BoxShadow(color: Colors.grey, blurRadius: 5, spreadRadius: 1, offset: Offset(0, -1))],
      ),
      child: ClipRRect(
        borderRadius: const BorderRadius.only(topLeft: Radius.circular(25), topRight: Radius.circular(25)),
        child: BottomNavigationBar(
          backgroundColor: Colors.white,
          selectedItemColor: Colors.lightGreen,
          unselectedItemColor: Colors.grey,
          showSelectedLabels: false,
          showUnselectedLabels: false,
          currentIndex: _selectedIndex,
          onTap: _onItemTapped,
          items: const <BottomNavigationBarItem>[
            BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.add_circle), label: 'Add'),
            BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
          ],
        ),
      ),
    );
  }
}
