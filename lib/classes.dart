// User Account class for the client
class UserAccount {
  // Instance variables
  String firstName;
  String lastName;
  String dateOfBirth;
  String streetAddress;
  String city;
  String state;

  String username;
  String password;

  // Bank Accounts
  List<BankAccount> allBankAccounts = [];
  static const int maxAccounts = 5;

  // Default Constructor
  UserAccount()
      : firstName = '',
        lastName = '',
        dateOfBirth = '',
        streetAddress = '',
        city = '',
        state = '',
        username = '',
        password = '';

  // Specific Constructor
  UserAccount.withDetails({
    required this.firstName,
    required this.lastName,
    required this.dateOfBirth,
    required this.streetAddress,
    required this.city,
    required this.state,
    required this.username,
    required this.password,
  });

  // JSON serialization methods
  Map<String, dynamic> toJson() {
    return {
      'firstName': firstName,
      'lastName': lastName,
      'dateOfBirth': dateOfBirth,
      'streetAddress': streetAddress,
      'city': city,
      'state': state,
      'username': username,
      'password': password,
      'allBankAccounts':
      allBankAccounts.map((account) => account.toJson()).toList(),
    };
  }

  factory UserAccount.fromJson(Map<String, dynamic> json) {
    UserAccount user = UserAccount.withDetails(
      firstName: json['firstName'] ?? '',
      lastName: json['lastName'] ?? '',
      dateOfBirth: json['dateOfBirth'] ?? '',
      streetAddress: json['streetAddress'] ?? '',
      city: json['city'] ?? '',
      state: json['state'] ?? '',
      username: json['username'] ?? '',
      password: json['password'] ?? '',
    );

    if (json['allBankAccounts'] != null) {
      user.allBankAccounts = (json['allBankAccounts'] as List)
          .map((accountJson) => BankAccount.fromJson(accountJson))
          .toList();
    }

    return user;
  }

  // Mutators
  void setFirstName(String firstName) {
    if (firstName.trim().isEmpty) {
      throw ArgumentError("First name cannot be empty.");
    }

    if (!RegExp(r'^[a-zA-Z\s]+$').hasMatch(firstName)) {
      throw ArgumentError(
          "First name cannot contain numbers or special characters.");
    }

    // Capitalize first letter
    String trimmed = firstName.trim();
    this.firstName =
        trimmed[0].toUpperCase() + trimmed.substring(1).toLowerCase();
  }

  void setLastName(String lastName) {
    if (lastName.trim().isEmpty) {
      throw ArgumentError("Last name cannot be empty.");
    }

    if (!RegExp(r'^[a-zA-Z\s]+$').hasMatch(lastName)) {
      throw ArgumentError(
          "Last name cannot contain numbers or special characters.");
    }

    // Capitalize first letter
    String trimmed = lastName.trim();
    this.lastName =
        trimmed[0].toUpperCase() + trimmed.substring(1).toLowerCase();
  }

  void setDateOfBirth(String dateOfBirth) {
    if (dateOfBirth.isEmpty) {
      throw ArgumentError("Date of birth has to be provided.");
    }
    this.dateOfBirth = dateOfBirth;
  }

  void setStreetAddress(String streetAddress) {
    if (streetAddress.isEmpty) {
      throw ArgumentError("Street address cannot be empty.");
    }
    this.streetAddress = streetAddress;
  }

  void setCity(String city) {
    if (city.isEmpty) {
      throw ArgumentError("City cannot be empty.");
    }

    // Capitalize first letter
    String trimmed = city.trim();
    this.city = trimmed[0].toUpperCase() + trimmed.substring(1).toLowerCase();
  }

  void setState(String state) {
    if (state.isEmpty) {
      throw ArgumentError("State cannot be empty.");
    }
    this.state = state;
  }

  void setUsername(String username) {
    if (username.isEmpty) {
      throw ArgumentError("Username cannot be empty.");
    }
    this.username = username;
  }

  void setPassword(String password) {
    // Check if password contains at least 2 digits
    int digitCount = 0;

    for (int i = 0; i < password.length; i++) {
      if (RegExp(r'\d').hasMatch(password[i])) {
        digitCount++;
      }
    }

    if (digitCount < 2) {
      throw ArgumentError("Password must contain at least 2 digits.");
    }

    this.password = password;
  }

  // Special Purpose Methods

  // Adds a bank account
  void addBankAccount(BankAccount bankAccount) {
    if (allBankAccounts.length < maxAccounts) {
      allBankAccounts.add(bankAccount);
    } else {
      throw ArgumentError(
          "Cannot add more bank accounts. Maximum limit reached.");
    }
  }

  // Deletes a bank account
  void deleteBankAccount(String searchQuery) {
    int index = allBankAccounts
        .indexWhere((account) => account.accountID == searchQuery);

    if (index != -1) {
      allBankAccounts.removeAt(index);
    } else {
      throw ArgumentError("Bank account with the provided ID not found.");
    }
  }
}

// Bank Account Class with inheritance
// Abstract Superclass
abstract class BankAccount {
  // Instance Variables
  String accountID = '';
  String accountName = '';
  double currentBalance = 0.0;

  // Default Constructor
  BankAccount();

  // Specific Constructor
  BankAccount.withDeposit(double depositAmount) {
    depositIntoAccount(depositAmount);
    generateAccountID();
  }

  // Special Purpose Methods
  // Generates an Account ID (by generating a random number between 0-20)
  void generateAccountID() {
    int randomNumber = (DateTime.now().millisecondsSinceEpoch % 1000000);
    accountID = randomNumber.toString();
  }

  // Deposits money into the account
  void depositIntoAccount(double depositAmount) {
    if (depositAmount < 0) {
      throw ArgumentError("Deposit amount cannot be negative.");
    }
    currentBalance += depositAmount;
  }

  // Withdraws money from the account
  void withdrawFromAccount(double withdrawAmount) {
    if (withdrawAmount > currentBalance) {
      throw ArgumentError("Amount is greater than your balance.");
    } else if (withdrawAmount < 0) {
      throw ArgumentError("Withdraw amount cannot be negative.");
    }
    currentBalance -= withdrawAmount;
  }

  // Mutator for accountName
  void setAccountName(String accountName) {
    if (accountName.trim().isEmpty) {
      throw ArgumentError("Account name cannot be empty.");
    }
    this.accountName = accountName.trim();
  }

  // JSON serialization methods
  Map<String, dynamic> toJson() {
    return {
      'type': runtimeType.toString(),
      'accountID': accountID,
      'accountName': accountName,
      'currentBalance': currentBalance,
    };
  }

  static BankAccount fromJson(Map<String, dynamic> json) {
    String type = json['type'] ?? 'CheckingAccount';

    if (type == 'SavingsAccount') {
      SavingsAccount account = SavingsAccount.withDetails(
        currentBalance: json['currentBalance'] ?? 0.0,
        accountName: json['accountName'] ?? '',
        preferredInterestRate: json['preferredInterestRate'] ?? 0.0,
        minimumBalance: json['minimumBalance'] ?? 0.0,
        numOfWithdrawalsPermitted: json['numOfWithdrawalsPermitted'] ?? 0,
      );
      account.accountID = json['accountID'] ?? '';
      return account;
    } else {
      CheckingAccount account = CheckingAccount();
      account.accountID = json['accountID'] ?? '';
      account.accountName = json['accountName'] ?? '';
      account.currentBalance = json['currentBalance'] ?? 0.0;
      return account;
    }
  }
}

// Checking Account Class
/* Subclass of BankAccount */

// Checking Account Class
// Subclass of BankAccount
class CheckingAccount extends BankAccount {
  // Default Constructor
  CheckingAccount();

  // Specific Constructor
  CheckingAccount.withDeposit(super.depositAmount, String accountName)
      : super.withDeposit() {
    setAccountName(accountName);
  }
}

// Savings Account Class
// Subclass of BankAccount
class SavingsAccount extends BankAccount {
  // Instance Variables
  double preferredInterestRate = 0.0;
  double minimumBalance = 0.0;
  int numOfWithdrawalsPermitted = 0;

  // Default Constructor
  SavingsAccount();

  // Specific Constructor
  SavingsAccount.withDetails({
    required double currentBalance,
    required String accountName,
    required this.preferredInterestRate,
    required this.minimumBalance,
    required this.numOfWithdrawalsPermitted,
  }) : super.withDeposit(currentBalance) {
    setAccountName(accountName);
    if (preferredInterestRate < 0) {
      throw ArgumentError("Preferred interest rate cannot be negative.");
    }
    if (minimumBalance < 0) {
      throw ArgumentError("Minimum balance cannot be negative.");
    }
    if (numOfWithdrawalsPermitted < 0) {
      throw ArgumentError(
          "Number of withdrawals permitted cannot be negative.");
    }
  }

  // Mutators
  void setPreferredInterestRate(double preferredInterestRate) {
    if (preferredInterestRate < 0) {
      throw ArgumentError("Preferred interest rate cannot be negative.");
    }
    this.preferredInterestRate = preferredInterestRate;
  }

  void setMinimumBalance(double minimumBalance) {
    if (minimumBalance < 0) {
      throw ArgumentError("Minimum balance cannot be negative.");
    }
    this.minimumBalance = minimumBalance;
  }

  void setNumOfWithdrawalsPermitted(int numOfWithdrawalsPermitted) {
    if (numOfWithdrawalsPermitted < 0) {
      throw ArgumentError(
          "Number of withdrawals permitted cannot be negative.");
    }
    this.numOfWithdrawalsPermitted = numOfWithdrawalsPermitted;
  }

  // Special Purpose Methods
  // Decreases the number of withdrawals allowed at each time a withdrawal has been made
  void decrementNumOfWithdrawalsPermitted() {
    numOfWithdrawalsPermitted--;
  }

  // Returns a boolean if the number of withdrawals is allowed
  bool isWithdrawalAllowed(double withdrawalAmount) {
    return numOfWithdrawalsPermitted > 0;
  }

  @override
  Map<String, dynamic> toJson() {
    var json = super.toJson();
    json['preferredInterestRate'] = preferredInterestRate;
    json['minimumBalance'] = minimumBalance;
    json['numOfWithdrawalsPermitted'] = numOfWithdrawalsPermitted;
    return json;
  }
}

// Loan Account Class
// Subclass of BankAccount
class LoanAccount extends BankAccount {
  // Instance variables
  double loanAmount = 0.0;
  double interestRate = 0.0;
  double totalAmount = 0.0;

  // Default Constructor
  LoanAccount();

  // Specific Constructor
  LoanAccount.withDetails({
    required this.loanAmount,
    required this.interestRate,
    required String accountName,
  }) {
    setAccountName(accountName);
    if (loanAmount < 0) {
      throw ArgumentError("Loan amount cannot be negative.");
    }
    if (interestRate < 0) {
      throw ArgumentError("Interest rate cannot be negative.");
    }
    calculateTotalAmount();
    currentBalance = totalAmount; // Set balance to total amount owed
    generateAccountID();
  }

  // Mutators
  void setLoanAmount(double loanAmount) {
    if (loanAmount < 0) {
      throw ArgumentError("Loan amount cannot be negative.");
    }
    this.loanAmount = loanAmount;
  }

  void setInterestRate(double interestRate) {
    if (interestRate < 0) {
      throw ArgumentError("Interest rate cannot be negative.");
    }
    this.interestRate = interestRate;
  }

  // Special Purpose Methods
  // Method to calculate total amount (loan amount + interest)
  void calculateTotalAmount() {
    double interestAmount = loanAmount * interestRate;
    totalAmount = loanAmount + interestAmount;
  }

  // Method to pay total amount
  void payTotalAmount(double paymentAmount) {
    if (paymentAmount < 0) {
      throw ArgumentError("Payment amount cannot be negative.");
    }

    if (paymentAmount > totalAmount) {
      throw ArgumentError("The payment amount exceeds the total amount.");
    }

    totalAmount -= paymentAmount;
  }
}