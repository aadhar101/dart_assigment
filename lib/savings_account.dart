import 'bank_account.dart';
import 'interest_bearing.dart';

class SavingsAccount extends BankAccount implements InterestBearing {
  int _withdrawCount = 0;

  SavingsAccount(int acc, String name, double bal) : super(acc, name, bal);

  @override
  void deposit(double amount) {
    if (amount <= 0) return;
    balance = balance + amount;
  }

  @override
  void withdraw(double amount) {
    if (amount <= 0) return;

    if (balance - amount < 500) {
      print("Cannot withdraw. Minimum balance of 500 required.");
      return;
    }

    if (_withdrawCount >= 3) {
      print("Withdrawal limit exceeded for this month.");
      return;
    }

    balance = balance - amount;
    _withdrawCount++;
  }

  @override
  void calculateInterest() {
    double interest = balance * 0.02;
    balance = balance + interest;
  }
}
