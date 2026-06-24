import 'package:flutter/material.dart';
import 'classes.dart';
import 'all_bank_accounts.dart';
import 'deposit.dart';
import 'awards.dart';
import 'settings.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key, required this.currentUser});

  final UserAccount currentUser;

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  int _currentPage = 0;

  @override
  Widget build(BuildContext context) {
    final List<Widget> allPages = [
      AllBankAccounts(currentUser: widget.currentUser),
      Deposit(currentUser: widget.currentUser),
      Awards(currentUser: widget.currentUser),
      Settings(currentUser: widget.currentUser),
    ];

    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        title: Text(
          'Golden Bank',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.amberAccent,
        automaticallyImplyLeading: false,
      ),
      body: allPages[_currentPage],
      backgroundColor: Color.fromARGB(255, 255, 247, 220),
      bottomNavigationBar: NavigationBar(
        backgroundColor: Colors.amberAccent,
        indicatorColor: Color.fromARGB(255, 255, 232, 155),
        selectedIndex: _currentPage,
        onDestinationSelected: (int index) {
          setState(() {
            _currentPage = index;
          });
        },
        destinations: [
          NavigationDestination(
            icon: Icon(Icons.account_balance),
            label: 'Accounts',
          ),
          NavigationDestination(
            icon: Icon(Icons.savings),
            label: 'Deposit',
          ),
          NavigationDestination(
            icon: Icon(Icons.emoji_events),
            label: 'Awards',
          ),
          NavigationDestination(
            icon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}
