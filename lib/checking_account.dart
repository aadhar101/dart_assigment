import 'bank_account.dart';

class CheckingAccount extends BankAccount {
  CheckingAccount(int acc, String name, double bal) : super(acc, name, bal);

  @override
  void deposit(double amount) {
    if (amount <= 0) return;
    balance = balance + amount;
  }

  @override
  void withdraw(double amount) {
    if (amount <= 0) return;

    balance = balance - amount;

    if (balance < 0) {
      print("Overdraft fee applied.");
      balance = balance - 35;
    }
  }
}
