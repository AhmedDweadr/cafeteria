import 'package:cafe/Home.dart';
import 'package:cafe/user.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
//import 'package:shared_preferences/shared_preferences.dart';

class LoginPage extends StatefulWidget {
  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();
  AuthService authService = AuthService();
  login() async {
    if (_formKey.currentState!.validate()) {
      // إذا كانت البيانات المدخلة صحيحة، نقوم بتسجيل الدخول

      final UserLoginProvider = context.read<loginuser>();

      var responseBody = await authService.login(email.text, password.text);
      UserLoginProvider.name = responseBody['user']['name'];
      UserLoginProvider.id = responseBody['user']['Sid'] ?? 0;

      if (responseBody['status'] == 'success') {
        
        //  SharedPreferences spf = await SharedPreferences.getInstance();
        // spf.setString("name",  UserLoginProvider.name);
        // spf.setString("email", email.text);
        //  spf.setBool("islogin", true);

        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("login successful! 🎉")));

        if (email.text.contains("@admin.com")) {
          Navigator.of(context).pushReplacementNamed("AdminDashboard");
        } else if (email.text.contains("@staff.com")) {
          Navigator.of(context).pushReplacementNamed("OrdersPage");
        } else {
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(
              builder:
                  (context) =>
                      HomePage(studentName: UserLoginProvider.name, ""),
            ),
          );
        }
      } else {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("login failed! 😢")));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Login"), backgroundColor: Colors.teal),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              Icon(Icons.lock_open, size: 100, color: Colors.teal),
              SizedBox(height: 20),

              // Email Field
              TextFormField(
                controller: email,
                decoration: InputDecoration(
                  labelText: "Email",
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.emailAddress,
                validator:
                    (value) => value!.isEmpty ? "Enter your email" : null,
                //  onSaved: (value) => email = value!,
              ),
              SizedBox(height: 15),

              // Password Field
              TextFormField(
                controller: password,
                decoration: InputDecoration(
                  labelText: "Password",
                  border: OutlineInputBorder(),
                ),
                obscureText: true,
                validator:
                    (value) => value!.isEmpty ? "Enter your password" : null,
                //     onSaved: (value) => password = value!,
              ),
              SizedBox(height: 25),

              // Login Button
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  padding: EdgeInsets.symmetric(vertical: 15),
                ),
                onPressed: () {
                  setState(() {
                    login();
                  });
                },
                child: Text("Login", style: TextStyle(fontSize: 18)),
              ),

              SizedBox(height: 15),

              // Navigate to Register
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Don't have an account? "),
                  TextButton(
                    onPressed: () {
                      // الانتقال لصفحة التسجيل
                      Navigator.of(context).pushNamed("RegisterPage");
                    },
                    child: Text("Register"),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class loginuser extends ChangeNotifier {
  String name = "";
  int id = 0;
}
