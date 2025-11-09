import 'bank.dart';
import 'savings_account.dart';
import 'checking_account.dart';
import 'premium_account.dart';

void main() {
  Bank bank = Bank();

  var acc1 = SavingsAccount(1001, "Rijan", 1200);
  var acc2 = CheckingAccount(1002, "Samir", 300);
  var acc3 = PremiumAccount(1003, "Aayush", 15000);

  bank.createAccount(acc1);
  bank.createAccount(acc2);
  bank.createAccount(acc3);

  acc1.deposit(300);
  acc1.withdraw(200);

  bank.transfer(1003, 1002, 1000);

  print("\nBank Accounts Report:");
  bank.report();
}
