abstract class BankAccount {
  int _accountNumber;
  String _holderName;
  double _balance;

  BankAccount(this._accountNumber, this._holderName, this._balance);

  int get accountNumber => _accountNumber;
  String get holderName => _holderName;
  double get balance => _balance;

  set holderName(String name) {
    if (name.isEmpty) return;
    _holderName = name;
  }

  set balance(double amount) {
    if (amount < 0) return;
    _balance = amount;
  }

  void displayInfo() {
    print("Account Number: $_accountNumber");
    print("Holder: $_holderName");
    print("Balance: \$$_balance");
  }

  void deposit(double amount);
  void withdraw(double amount);
}
