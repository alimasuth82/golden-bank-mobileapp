import 'package:flutter/material.dart';
import 'classes.dart';

class Awards extends StatefulWidget {
  const Awards({super.key, required this.currentUser});

  final UserAccount currentUser;

  @override
  State<Awards> createState() => _AwardsState();
}

class _AwardsState extends State<Awards> {
  @override
  Widget build(BuildContext context) {
    // Calculate user statistics
    int totalAccounts = widget.currentUser.allBankAccounts.length;
    double totalBalance = 0;
    int savingsAccounts = 0;
    int checkingAccounts = 0;
    int loanAccounts = 0;

    for (var account in widget.currentUser.allBankAccounts) {
      totalBalance += account.currentBalance;
      if (account is SavingsAccount) savingsAccounts++;
      if (account is CheckingAccount) checkingAccounts++;
      if (account is LoanAccount) loanAccounts++;
    }

    // Calculate achievements
    List<Achievement> achievements = [
      // Account creation achievements
      Achievement(
        title: 'First Steps',
        description: 'Create your first bank account',
        icon: Icons.account_balance_wallet,
        isUnlocked: totalAccounts >= 1,
        progress: totalAccounts >= 1 ? 1.0 : 0.0,
      ),
      Achievement(
        title: 'Account Collector',
        description: 'Create 3 different accounts',
        icon: Icons.collections,
        isUnlocked: totalAccounts >= 3,
        progress: totalAccounts / 3,
      ),
      Achievement(
        title: 'Portfolio Master',
        description: 'Create 5 bank accounts',
        icon: Icons.emoji_events,
        isUnlocked: totalAccounts >= 5,
        progress: totalAccounts / 5,
      ),

      // Balance achievements
      Achievement(
        title: 'Saver Starter',
        description: 'Reach \$1,000 total balance',
        icon: Icons.savings,
        isUnlocked: totalBalance >= 1000,
        progress: (totalBalance / 1000).clamp(0.0, 1.0),
      ),
      Achievement(
        title: 'Money Manager',
        description: 'Reach \$5,000 total balance',
        icon: Icons.trending_up,
        isUnlocked: totalBalance >= 5000,
        progress: (totalBalance / 5000).clamp(0.0, 1.0),
      ),
      Achievement(
        title: 'Golden Saver',
        description: 'Reach \$10,000 total balance',
        icon: Icons.workspace_premium,
        isUnlocked: totalBalance >= 10000,
        progress: (totalBalance / 10000).clamp(0.0, 1.0),
      ),

      // Account type achievements
      Achievement(
        title: 'Savings Expert',
        description: 'Open a savings account',
        icon: Icons.account_balance,
        isUnlocked: savingsAccounts >= 1,
        progress: savingsAccounts >= 1 ? 1.0 : 0.0,
      ),
      Achievement(
        title: 'Daily Banking',
        description: 'Open a checking account',
        icon: Icons.credit_card,
        isUnlocked: checkingAccounts >= 1,
        progress: checkingAccounts >= 1 ? 1.0 : 0.0,
      ),
      Achievement(
        title: 'Diversified',
        description: 'Have all three account types',
        icon: Icons.dashboard,
        isUnlocked:
        savingsAccounts >= 1 && checkingAccounts >= 1 && loanAccounts >= 1,
        progress: (savingsAccounts >= 1 ? 0.33 : 0.0) +
            (checkingAccounts >= 1 ? 0.33 : 0.0) +
            (loanAccounts >= 1 ? 0.34 : 0.0),
      ),
    ];

    int unlockedCount = achievements.where((a) => a.isUnlocked).length;
    double overallProgress = unlockedCount / achievements.length;

    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 24),

            // Header
            const Center(
              child: Text(
                'Achievements',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Center(
              child: Text(
                'Unlock rewards by using Golden Bank',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.black54,
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Overall Progress Card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.amberAccent,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.black, width: 2),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Overall Progress',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      Text(
                        '$unlockedCount / ${achievements.length}',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: LinearProgressIndicator(
                      value: overallProgress,
                      minHeight: 12,
                      backgroundColor: Colors.black26,
                      valueColor:
                      const AlwaysStoppedAnimation<Color>(Colors.black),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${(overallProgress * 100).toStringAsFixed(0)}% Complete',
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.black87,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Achievements List
            Expanded(
              child: ListView.builder(
                itemCount: achievements.length,
                itemBuilder: (context, index) {
                  final achievement = achievements[index];
                  return _buildAchievementCard(achievement);
                },
              ),
            ),
          ],
        ),
      ),
      backgroundColor: const Color.fromARGB(255, 255, 247, 220),
    );
  }

  Widget _buildAchievementCard(Achievement achievement) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: achievement.isUnlocked ? Colors.white : Colors.grey.shade200,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: achievement.isUnlocked ? Colors.black : Colors.black38,
          width: 1.5,
        ),
      ),
      child: Row(
        children: [
          // Icon
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: achievement.isUnlocked
                  ? Colors.amberAccent
                  : Colors.grey.shade300,
              shape: BoxShape.circle,
            ),
            child: Icon(
              achievement.icon,
              size: 32,
              color: achievement.isUnlocked ? Colors.black : Colors.black38,
            ),
          ),

          const SizedBox(width: 16),

          // Text and Progress
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  achievement.title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color:
                    achievement.isUnlocked ? Colors.black : Colors.black54,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  achievement.description,
                  style: TextStyle(
                    fontSize: 13,
                    color: achievement.isUnlocked
                        ? Colors.black87
                        : Colors.black45,
                  ),
                ),
                if (!achievement.isUnlocked) ...[
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: achievement.progress,
                      minHeight: 6,
                      backgroundColor: Colors.black12,
                      valueColor: const AlwaysStoppedAnimation<Color>(
                          Colors.amberAccent),
                    ),
                  ),
                ],
              ],
            ),
          ),

          // Checkmark or Lock
          const SizedBox(width: 12),
          Icon(
            achievement.isUnlocked ? Icons.check_circle : Icons.lock,
            color:
            achievement.isUnlocked ? Colors.green.shade700 : Colors.black38,
            size: 28,
          ),
        ],
      ),
    );
  }
}

class Achievement {
  final String title;
  final String description;
  final IconData icon;
  final bool isUnlocked;
  final double progress;

  Achievement({
    required this.title,
    required this.description,
    required this.icon,
    required this.isUnlocked,
    required this.progress,
  });
}