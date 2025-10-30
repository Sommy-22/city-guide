import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/auth_service.dart';
import 'home_page.dart';


class RegisterPage extends StatefulWidget {
  @override
  _RegisterPageState createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  String email = '';
  String password = '';
  bool loading = false;
  String error = '';

  void _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() { loading = true; error = ''; });

    final auth = Provider.of<AuthService>(context, listen: false);
    try {
      await auth.register(email.trim(), password.trim());
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => HomePage()));
    } catch (e) {
      setState(() { error = 'Registration failed. Try another email.'; });
    } finally {
      setState(() { loading = false; });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Register')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(children: [
          SizedBox(height: 12),
          Form(
            key: _formKey,
            child: Column(children: [
              TextFormField(
                decoration: InputDecoration(labelText: 'Email'),
                onChanged: (v) => email = v,
                validator: (v) => v != null && v.contains('@') ? null : 'Enter valid email',
              ),
              SizedBox(height: 10),
              TextFormField(
                decoration: InputDecoration(labelText: 'Password'),
                obscureText: true,
                onChanged: (v) => password = v,
                validator: (v) => v != null && v.length >= 6 ? null : 'Password min 6 chars',
              ),
              SizedBox(height: 20),
              if (error.isNotEmpty) Text(error, style: TextStyle(color: Colors.red)),
              ElevatedButton(
                onPressed: loading ? null : _submit,
                child: loading ? CircularProgressIndicator(color: Colors.white) : Text('Create Account'),
              ),
            ]),
          ),
        ]),
      ),
    );
  }
}
