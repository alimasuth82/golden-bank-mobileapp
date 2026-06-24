import 'package:flutter/material.dart';
import 'classes.dart';
import 'main.dart';

class Deposit extends StatefulWidget {
  const Deposit({super.key, required this.currentUser});

  final UserAccount currentUser;

  @override
  State<Deposit> createState() => _DepositState();
}

class _DepositState extends State<Deposit> {
  BankAccount? selectedAccount;
  final TextEditingController amountCtrl = TextEditingController();

  @override
  void dispose() {
    amountCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
                'Make a Deposit',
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
                'Add funds to your account',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.black54,
                ),
              ),
            ),

            const SizedBox(height: 32),

            // Account Selection
            const Text(
              'Select Account',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 12),

            widget.currentUser.allBankAccounts.isEmpty
                ? Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.black, width: 1.5),
              ),
              child: const Center(
                child: Text(
                  'No accounts available.\nCreate an account to get started.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.black54,
                  ),
                ),
              ),
            )
                : Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.black, width: 1.5),
              ),
              child: DropdownButton<BankAccount>(
                value: selectedAccount,
                isExpanded: true,
                underline: const SizedBox(),
                hint: const Text(
                  'Choose an account',
                  style: TextStyle(color: Colors.black54),
                ),
                dropdownColor: Colors.white,
                icon: const Icon(Icons.arrow_drop_down,
                    color: Colors.black),
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 16,
                ),
                items: widget.currentUser.allBankAccounts
                    .map((BankAccount account) {
                  String accountType = account is CheckingAccount
                      ? 'Checking'
                      : account is SavingsAccount
                      ? 'Savings'
                      : 'Loan';

                  return DropdownMenuItem<BankAccount>(
                    value: account,
                    child: Row(
                      children: [
                        Icon(
                          account is CheckingAccount
                              ? Icons.account_balance_wallet
                              : account is SavingsAccount
                              ? Icons.savings
                              : Icons.credit_card,
                          color: Colors.black87,
                          size: 24,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                account.accountName,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16,
                                ),
                              ),
                              Text(
                                '$accountType • ${account.accountID}',
                                style: const TextStyle(
                                  fontSize: 13,
                                  color: Colors.black54,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Text(
                          '\$${account.currentBalance.toStringAsFixed(2)}',
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
                onChanged: (BankAccount? newValue) {
                  setState(() {
                    selectedAccount = newValue;
                  });
                },
              ),
            ),

            const SizedBox(height: 32),

            // Amount Input
            const Text(
              'Deposit Amount',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: Colors.black, width: 1.5),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Row(
                children: [
                  const Text(
                    '\$',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 24,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextFormField(
                      controller: amountCtrl,
                      keyboardType: TextInputType.number,
                      style: const TextStyle(
                        color: Colors.black,
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                      ),
                      cursorColor: Colors.black,
                      decoration: const InputDecoration(
                        hintText: '0.00',
                        hintStyle: TextStyle(color: Colors.black38),
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(vertical: 16),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),

            // Deposit Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: widget.currentUser.allBankAccounts.isEmpty
                    ? null
                    : _makeDeposit,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.amberAccent,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  disabledBackgroundColor: Colors.grey.shade300,
                ),
                child: const Text(
                  'Deposit',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Info Card
            if (selectedAccount != null) ...[
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 255, 250, 230),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.black26, width: 1),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.info_outline,
                        color: Colors.black87, size: 20),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Funds will be deposited into ${selectedAccount!.accountName}',
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
      backgroundColor: const Color.fromARGB(255, 255, 247, 220),
    );
  }

  void _makeDeposit() async {
    String inputText = amountCtrl.text.trim();

    // Validation
    if (selectedAccount == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select an account')),
      );
      return;
    }

    if (inputText.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter an amount')),
      );
      return;
    }

    double? amount = double.tryParse(inputText);

    if (amount == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a valid number')),
      );
      return;
    }

    try {
      setState(() {
        selectedAccount!.depositIntoAccount(amount);
      });
      await saveAllUsers();

      // Clear the input
      amountCtrl.clear();

      // Show success message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Deposit successful!',
          ),
        ),
      );
    } catch (e) {
      String errorMessage = e.toString();
      if (errorMessage.startsWith('Invalid argument(s): ')) {
        errorMessage = errorMessage.substring('Invalid argument(s): '.length);
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(errorMessage)),
      );
    }
  }
}
