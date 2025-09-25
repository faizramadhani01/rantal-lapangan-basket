class User {
  // Enkapsulasi: properti private
  String _username;
  String _password;

  User(this._username, this._password);

  // Getter
  String get username => _username;

  // Setter
  set password(String value) => _password = value;

  // Polymorphism: method login
  bool login(String username, String password) {
    return _username == username && _password == password;
  }
}

// Inheritance: Admin turunan dari User
class Admin extends User {
  Admin(String username, String password) : super(username, password);

  @override
  bool login(String username, String password) {
    // Admin login bisa punya logika berbeda
    return super.login(username, password) && username.startsWith("admin");
  }
}
