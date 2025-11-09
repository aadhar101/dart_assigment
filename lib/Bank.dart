import 'bank_account.dart';

class Bank {
  final List<BankAccount> _accounts = [];

  void createAccount(BankAccount account) {
    _accounts.add(account);
  }

  BankAccount? findAccount(int number) {
    for (var acc in _accounts) {
      if (acc.accountNumber == number) return acc;
    }
    return null;
  }

  void transfer(int from, int to, double amount) {
    var sender = findAccount(from);
    var receiver = findAccount(to);

    if (sender == null || receiver == null) {
      print("One of the accounts does not exist.");
      return;
    }

    sender.withdraw(amount);
    receiver.deposit(amount);
  }

  void report() {
    for (var acc in _accounts) {
      acc.displayInfo();
      print("------------------------");
    }
  }
}
