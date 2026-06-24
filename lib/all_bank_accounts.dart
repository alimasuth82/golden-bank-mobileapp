import 'package:flutter/material.dart';
import 'classes.dart';
import 'main.dart';

class AllBankAccounts extends StatefulWidget {
  const AllBankAccounts({super.key, required this.currentUser});

  final UserAccount currentUser;

  @override
  State<AllBankAccounts> createState() => _AllBankAccountsState();
}

class _AllBankAccountsState extends State<AllBankAccounts> {
  String _getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) {
      return 'Good morning';
    } else if (hour < 17) {
      return 'Good afternoon';
    } else {
      return 'Good evening';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            SizedBox(height: 24),
            Center(
              child: Text(
                '${_getGreeting()}, ${widget.currentUser.firstName}!',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(height: 24),
            // List of bank accounts
            Expanded(
              child: widget.currentUser.allBankAccounts.isEmpty
                  ? Center(
                child: Text(
                  'No accounts available.\nCreate an account to get started.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.black54,
                  ),
                ),
              )
                  : ListView.builder(
                itemCount: widget.currentUser.allBankAccounts.length,
                itemBuilder: (context, index) {
                  BankAccount account =
                  widget.currentUser.allBankAccounts[index];
                  String accountType = account is CheckingAccount
                      ? 'Checking Account'
                      : account is SavingsAccount
                      ? 'Savings Account'
                      : account is LoanAccount
                      ? 'Loan Account'
                      : 'Bank Account';

                  return Container(
                    margin: EdgeInsets.only(bottom: 12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.black, width: 1.5),
                    ),
                    child: ListTile(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => AccountDetailsScreen(
                              account: account,
                              user: widget.currentUser,
                            ),
                          ),
                        ).then((_) {
                          setState(
                                  () {}); // Refresh after deposit/withdraw/delete
                        });
                      },
                      leading: Icon(
                        account is CheckingAccount
                            ? Icons.account_balance_wallet
                            : account is SavingsAccount
                            ? Icons.savings
                            : Icons.credit_card,
                        color: Colors.black,
                        size: 32,
                      ),
                      title: Text(
                        account.accountName,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 4),
                          Text(
                            accountType,
                            style: TextStyle(
                                fontSize: 14,
                                color: Colors.black87,
                                fontWeight: FontWeight.w500),
                          ),
                          SizedBox(height: 2),
                          Text(
                            'ID: ${account.accountID}',
                            style: TextStyle(
                                fontSize: 13, color: Colors.black54),
                          ),
                          SizedBox(height: 2),
                          Text(
                            'Balance: \$${account.currentBalance.toStringAsFixed(2)}',
                            style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                      trailing: Icon(Icons.arrow_forward_ios),
                    ),
                  );
                },
              ),
            ),
            // Create Bank Account Button
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        AccountTypeSelectionScreen(user: widget.currentUser),
                  ),
                ).then((_) {
                  // Refresh the UI when returning from account creation
                  setState(() {});
                });
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.amberAccent,
                padding: EdgeInsets.symmetric(horizontal: 32, vertical: 16),
              ),
              child: Text(
                'Create Bank Account',
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
            SizedBox(height: 16),
          ],
        ),
      ),
      backgroundColor: Color.fromARGB(255, 255, 247, 220),
    );
  }
}

// Account Type Selection Screen
// Creating a Bank Account - Account Type Selection Screen
class AccountTypeSelectionScreen extends StatelessWidget {
  final UserAccount user;

  const AccountTypeSelectionScreen({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: const Color.fromARGB(255, 255, 247, 220),
      appBar: AppBar(
        backgroundColor: Colors.amberAccent,
        centerTitle: true,
        title: const Text(
          "Create Bank Account",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 8),
            const Text(
              "Choose Account Type",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              "Select the type of account you'd like to create",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 15,
                color: Colors.black54,
              ),
            ),
            const SizedBox(height: 32),
            _typeCard(
              context,
              "Checking Account",
              "Daily transactions and easy access",
              Icons.account_balance_wallet,
              "checking",
            ),
            const SizedBox(height: 16),
            _typeCard(
              context,
              "Savings Account",
              "Earn interest on your balance",
              Icons.savings,
              "savings",
            ),
            const SizedBox(height: 16),
            _typeCard(
              context,
              "Loan Account",
              "Borrow funds with flexible terms",
              Icons.credit_card,
              "loan",
            ),
          ],
        ),
      ),
    );
  }

  Widget _typeCard(BuildContext context, String title, String description,
      IconData icon, String type) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => CreateAccountFormScreen(
              accountType: type,
              user: user,
            ),
          ),
        );
      },
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.black, width: 1.5),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.amberAccent,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                icon,
                size: 32,
                color: Colors.black,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.black54,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.arrow_forward_ios,
              size: 20,
              color: Colors.black54,
            ),
          ],
        ),
      ),
    );
  }
}

class CreateAccountFormScreen extends StatefulWidget {
  final String accountType;
  final UserAccount user;

  const CreateAccountFormScreen({
    super.key,
    required this.accountType,
    required this.user,
  });

  @override
  State<CreateAccountFormScreen> createState() =>
      _CreateAccountFormScreenState();
}

class _CreateAccountFormScreenState extends State<CreateAccountFormScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController nameCtrl = TextEditingController();
  final TextEditingController amountCtrl = TextEditingController();
  final TextEditingController rateCtrl = TextEditingController();
  final TextEditingController termCtrl = TextEditingController();
  final TextEditingController minBalanceCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    String title = widget.accountType == "checking"
        ? "New Checking Account"
        : widget.accountType == "savings"
        ? "New Savings Account"
        : "New Loan Account";

    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: const Color.fromARGB(255, 255, 247, 220),
      appBar: AppBar(
        backgroundColor: Colors.amberAccent,
        centerTitle: true,
        title: Text(
          title,
          style: const TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              const SizedBox(height: 16),

              // Info Card
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.amberAccent.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.black26, width: 1),
                ),
                child: Row(
                  children: [
                    Icon(
                      widget.accountType == "checking"
                          ? Icons.account_balance_wallet
                          : widget.accountType == "savings"
                          ? Icons.savings
                          : Icons.credit_card,
                      color: Colors.black87,
                      size: 24,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        widget.accountType == "checking"
                            ? "Set up your daily banking account"
                            : widget.accountType == "savings"
                            ? "Start saving and earning interest"
                            : "Get the funds you need",
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),
              _input("Account Name", nameCtrl),
              const SizedBox(height: 20),
              if (widget.accountType == "checking")
                _input("Initial Deposit", amountCtrl,
                    number: true, prefix: "\$"),
              if (widget.accountType == "savings") ...[
                _input("Initial Deposit", amountCtrl,
                    number: true, prefix: "\$"),
                const SizedBox(height: 20),
                _input("Minimum Balance", minBalanceCtrl,
                    number: true, prefix: "\$"),
                const SizedBox(height: 20),
                _input("Interest Rate", rateCtrl, number: true, suffix: "%"),
              ],
              if (widget.accountType == "loan") ...[
                _input("Loan Amount", amountCtrl, number: true, prefix: "\$"),
                const SizedBox(height: 20),
                _input("Interest Rate", rateCtrl, number: true, suffix: "%"),
              ],
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.amberAccent,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  onPressed: _createAccount,
                  child: const Text(
                    "Create Account",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _input(String label, TextEditingController ctrl,
      {bool number = false, String? prefix, String? suffix}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: ctrl,
          keyboardType: number ? TextInputType.number : TextInputType.text,
          style: const TextStyle(
            color: Colors.black,
            fontSize: 16,
          ),
          cursorColor: Colors.black,
          decoration: InputDecoration(
            prefixText: prefix,
            suffixText: suffix,
            prefixStyle: const TextStyle(
              color: Colors.black,
              fontSize: 16,
            ),
            suffixStyle: const TextStyle(
              color: Colors.black,
              fontSize: 16,
            ),
            filled: true,
            fillColor: Colors.white,
            border: const OutlineInputBorder(
              borderSide: BorderSide(color: Colors.black, width: 1.5),
            ),
            enabledBorder: const OutlineInputBorder(
              borderSide: BorderSide(color: Colors.black, width: 1.5),
            ),
            focusedBorder: const OutlineInputBorder(
              borderSide: BorderSide(color: Colors.black, width: 2),
            ),
            contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          ),
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return "Required";
            }
            return null;
          },
        ),
      ],
    );
  }

  void _createAccount() async {
    if (!_formKey.currentState!.validate()) return;

    try {
      late BankAccount newAccount;

      if (widget.accountType == "checking") {
        newAccount = CheckingAccount.withDeposit(
          double.parse(amountCtrl.text),
          nameCtrl.text,
        );
      } else if (widget.accountType == "savings") {
        newAccount = SavingsAccount.withDetails(
          currentBalance: double.parse(amountCtrl.text),
          accountName: nameCtrl.text,
          preferredInterestRate: double.parse(rateCtrl.text),
          minimumBalance: double.parse(minBalanceCtrl.text),
          numOfWithdrawalsPermitted: 6,
        );
      } else {
        newAccount = LoanAccount.withDetails(
          loanAmount: double.parse(amountCtrl.text),
          interestRate: double.parse(rateCtrl.text),
          accountName: nameCtrl.text,
        );
      }

      widget.user.addBankAccount(newAccount);
      await saveAllUsers();

      Navigator.pop(context);
      Navigator.pop(context);

      // Show success message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Bank account created successfully!')),
      );
    } catch (e) {
      String errorMessage = e.toString();
      // Remove "Invalid argument(s): " prefix if present
      if (errorMessage.startsWith('Invalid argument(s): ')) {
        errorMessage = errorMessage.substring('Invalid argument(s): '.length);
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(errorMessage)),
      );
    }
  }
}

// Bank Account Details
class AccountDetailsScreen extends StatefulWidget {
  final BankAccount account;
  final UserAccount user;

  const AccountDetailsScreen({
    super.key,
    required this.account,
    required this.user,
  });

  @override
  State<AccountDetailsScreen> createState() => _AccountDetailsScreenState();
}

class _AccountDetailsScreenState extends State<AccountDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    BankAccount acc = widget.account;

    String accountType = acc is CheckingAccount
        ? "Checking Account"
        : acc is SavingsAccount
        ? "Savings Account"
        : acc is LoanAccount
        ? "Loan Account"
        : "Bank Account";

    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: const Color.fromARGB(255, 255, 247, 220),
      appBar: AppBar(
        backgroundColor: Colors.amberAccent,
        centerTitle: true,
        title: Text(
          accountType,
          style: const TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 8),

            // Account icon and balance header
            Center(
              child: Column(
                children: [
                  Container(
                    padding: EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.amberAccent,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      acc is CheckingAccount
                          ? Icons.account_balance_wallet
                          : acc is SavingsAccount
                          ? Icons.savings
                          : Icons.credit_card,
                      size: 50,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    acc.accountName,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    accountType,
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.black54,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "\$${acc.currentBalance.toStringAsFixed(2)}",
                    style: const TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "Current Balance",
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.black54,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Account details card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: Colors.black, width: 1.5),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Account Details",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 12),
                  _infoRow("Account ID", acc.accountID, Icons.tag),
                  if (acc is SavingsAccount) ...[
                    const SizedBox(height: 10),
                    _infoRow("Interest Rate", "${acc.preferredInterestRate}%",
                        Icons.trending_up),
                    const SizedBox(height: 10),
                    _infoRow(
                        "Min. Balance",
                        "\$${acc.minimumBalance.toStringAsFixed(2)}",
                        Icons.account_balance),
                    const SizedBox(height: 10),
                    _infoRow(
                        "Withdrawals Left",
                        "${acc.numOfWithdrawalsPermitted}",
                        Icons.remove_circle_outline),
                  ],
                  if (acc is LoanAccount) ...[
                    const SizedBox(height: 10),
                    _infoRow(
                        "Loan Amount",
                        "\$${acc.loanAmount.toStringAsFixed(2)}",
                        Icons.attach_money),
                    const SizedBox(height: 10),
                    _infoRow("Interest Rate", "${acc.interestRate}%",
                        Icons.trending_up),
                    const SizedBox(height: 10),
                    _infoRow(
                        "Total Owed",
                        "\$${acc.totalAmount.toStringAsFixed(2)}",
                        Icons.calculate),
                  ],
                ],
              ),
            ),

            const Spacer(),

            // Action buttons - Different for Loan vs other accounts
            if (acc is! LoanAccount) ...[
              // Deposit button for non-loan accounts
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.amberAccent,
                  padding: EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                ),
                onPressed: () {
                  _openTransactionDialog(context, "Deposit");
                },
                child: const Text(
                  "Deposit",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),
              const SizedBox(height: 12),

              // Withdraw button for non-loan accounts
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.amberAccent,
                  padding: EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                ),
                onPressed: () {
                  _openTransactionDialog(context, "Withdraw");
                },
                child: const Text(
                  "Withdraw",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),
              const SizedBox(height: 12),
            ] else ...[
              // Repay Loan button for loan accounts
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.amberAccent,
                  padding: EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                ),
                onPressed: () {
                  _openRepayLoanDialog(context);
                },
                child: const Text(
                  "Repay Loan",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),
              const SizedBox(height: 12),
            ],

            // Delete Account button for all account types
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.amberAccent,
                padding: EdgeInsets.symmetric(horizontal: 32, vertical: 16),
              ),
              onPressed: () {
                _deleteAccount(context);
              },
              child: const Text(
                "Delete Account",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _infoRow(String label, String value, IconData icon) {
    return Row(
      children: [
        Icon(icon, size: 20, color: Colors.black54),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontSize: 13,
                  color: Colors.black54,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // Transaction popup
  void _openTransactionDialog(BuildContext context, String type) {
    TextEditingController amountCtrl = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: Color.fromARGB(255, 255, 247, 220),
        title: Text(
          "$type Amount",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: TextField(
          controller: amountCtrl,
          keyboardType: TextInputType.number,
          style: TextStyle(color: Colors.black),
          cursorColor: Colors.black,
          decoration: InputDecoration(
            hintText: "Enter amount",
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.black),
            ),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.black),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.black),
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            style: TextButton.styleFrom(
              overlayColor: Colors.yellow.withOpacity(0.2),
            ),
            child: const Text(
              "Cancel",
              style: TextStyle(color: Colors.black),
            ),
          ),
          ElevatedButton(
            onPressed: () async {
              String inputText = amountCtrl.text.trim();

              // Check for empty input
              if (inputText.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Please enter an amount')),
                );
                return;
              }

              double? amount = double.tryParse(inputText);

              // Check for invalid number
              if (amount == null) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Please enter a valid number')),
                );
                return;
              }

              try {
                setState(() {
                  if (type == "Deposit") {
                    widget.account.depositIntoAccount(amount);
                  } else {
                    widget.account.withdrawFromAccount(amount);
                  }
                });
                await saveAllUsers();

                Navigator.pop(context);

                // Show success message
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('$type successful!')),
                );
              } catch (e) {
                Navigator.pop(context);
                String errorMessage = e.toString();
                // Remove "Invalid argument(s): " prefix if present
                if (errorMessage.startsWith('Invalid argument(s): ')) {
                  errorMessage =
                      errorMessage.substring('Invalid argument(s): '.length);
                }
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(errorMessage)),
                );
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.amberAccent,
              overlayColor: Colors.yellow.withOpacity(0.2),
            ),
            child: const Text(
              "Confirm",
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Delete account
  void _deleteAccount(BuildContext context) {
    // Check if this is a loan account with outstanding balance
    if (widget.account is LoanAccount && widget.account.currentBalance > 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content: Text('Cannot delete account with outstanding balance')),
      );
      return;
    }

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: Color.fromARGB(255, 255, 247, 220),
        title: const Text(
          "Delete Account",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: const Text(
          "Are you sure you want to delete this account?",
          style: TextStyle(color: Colors.black87),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            style: TextButton.styleFrom(
              overlayColor: Colors.yellow.withOpacity(0.2),
            ),
            child: const Text(
              "Cancel",
              style: TextStyle(color: Colors.black),
            ),
          ),
          ElevatedButton(
            onPressed: () async {
              widget.user.deleteBankAccount(widget.account.accountID);
              await saveAllUsers();
              Navigator.pop(context);
              Navigator.pop(context);

              // Show success message
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Bank account deleted successfully!')),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.amberAccent,
              overlayColor: Colors.yellow.withOpacity(0.2),
            ),
            child: const Text(
              "Delete",
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Repay loan dialog
  void _openRepayLoanDialog(BuildContext context) {
    TextEditingController amountCtrl = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: Color.fromARGB(255, 255, 247, 220),
        title: Text(
          "Repay Loan",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: amountCtrl,
              keyboardType: TextInputType.number,
              style: TextStyle(color: Colors.black),
              cursorColor: Colors.black,
              decoration: InputDecoration(
                hintText: "Enter payment amount",
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.black),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.black),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.black),
                ),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            style: TextButton.styleFrom(
              overlayColor: Colors.yellow.withOpacity(0.2),
            ),
            child: const Text(
              "Cancel",
              style: TextStyle(color: Colors.black),
            ),
          ),
          ElevatedButton(
            onPressed: () async {
              String inputText = amountCtrl.text.trim();

              // Check for empty input
              if (inputText.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Please enter an amount')),
                );
                return;
              }

              double? amount = double.tryParse(inputText);

              // Check for invalid number
              if (amount == null) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Please enter a valid number')),
                );
                return;
              }

              try {
                setState(() {
                  widget.account.withdrawFromAccount(amount);
                });
                await saveAllUsers();

                Navigator.pop(context);

                // Show success message
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Loan payment successful!')),
                );
              } catch (e) {
                Navigator.pop(context);
                String errorMessage = e.toString();
                // Remove "Invalid argument(s): " prefix if present
                if (errorMessage.startsWith('Invalid argument(s): ')) {
                  errorMessage =
                      errorMessage.substring('Invalid argument(s): '.length);
                }
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(errorMessage)),
                );
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.amberAccent,
              overlayColor: Colors.yellow.withOpacity(0.2),
            ),
            child: const Text(
              "Confirm",
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}