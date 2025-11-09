import 'bank_account.dart';
import 'interest_bearing.dart';

class PremiumAccount extends BankAccount implements InterestBearing {
  PremiumAccount(int acc, String name, double bal) : super(acc, name, bal);

  @override
  void deposit(double amount) {
    if (amount <= 0) return;
    balance = balance + amount;
  }

  @override
  void withdraw(double amount) {
    if (amount <= 0) return;

    if (balance - amount < 10000) {
      print("Minimum balance of 10000 required.");
      return;
    }

    balance = balance - amount;
  }

  @override
  void calculateInterest() {
    double interest = balance * 0.05;
    balance = balance + interest;
  }
}
