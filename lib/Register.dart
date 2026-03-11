import 'package:cafe/user.dart';
import 'package:flutter/material.dart';
//import 'package:shared_preferences/shared_preferences.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  _RegisterPageState createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();

  // Controllers for form fields
  // These will be used to get the input values
  final TextEditingController name = TextEditingController();
  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();
  final TextEditingController confirmPassword = TextEditingController();

  AuthService authService = AuthService();

  
  Register() async {
    if (_formKey.currentState!.validate()) {
      if (password.text != confirmPassword.text) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("Passwords do not match")));
        return;
      }

      var responseBody = await authService.register(
        name.text,
        email.text,
        password.text,
      );

      if (responseBody['status'] == 'success') {
      //  SharedPreferences spf = await SharedPreferences.getInstance();
       // spf.setString("name", name.text);
       // spf.setString("email", email.text);
       // spf.setBool("islogin", true);

        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("Registration successful! 🎉")));
        Navigator.of(context).pushReplacementNamed("HomePage");
      } else {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("Registration failed! 😢")));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Register"), backgroundColor: Colors.teal),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              Icon(Icons.person_add, size: 100, color: Colors.teal),
              SizedBox(height: 20),

              // Name Field
              TextFormField(
                controller: name,
                decoration: InputDecoration(
                  labelText: "Full Name",
                  border: OutlineInputBorder(),
                ),
                validator: (value) => value!.isEmpty ? "Enter your name" : null,
                //   onSaved: (value) => name = value!,
              ),
              SizedBox(height: 15),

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
                //      onSaved: (value) => email = value!,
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
                    (value) =>
                        value!.length < 6
                            ? "Password must be at least 6 chars"
                            : null,
                //      onSaved: (value) => password = value!,
              ),
              SizedBox(height: 15),

              // Confirm Password Field
              TextFormField(
                controller: confirmPassword,
                decoration: InputDecoration(
                  labelText: "Confirm Password",
                  border: OutlineInputBorder(),
                ),
                obscureText: true,
                validator:
                    (value) =>
                        value != password.text
                            ? "Passwords do not match"
                            : null,
                //      onSaved: (value) => confirmPassword = value!,
              ),
              SizedBox(height: 25),

              // Register Button
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  padding: EdgeInsets.symmetric(vertical: 15),
                ),
                onPressed: () {
                  // هنا هيتعمل POST للـ API بتاع PHP + MySQL
                  Register();
                },
                child: Text("Register", style: TextStyle(fontSize: 18)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
