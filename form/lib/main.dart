import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'widget/button_widget.dart'; 
void main() async {
  
  WidgetsFlutterBinding.ensureInitialized();


  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);


  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  static const String title = 'TextFormField Example';

  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: title,

    
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.red),
      
      ),

      home: const MainPage(title: title),
    );
  }
}

class MainPage extends StatefulWidget {
  final String title;

  const MainPage({super.key, required this.title});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  final formKey = GlobalKey<FormState>();
  String username = '';
  String email = '';
  String password = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
       
        backgroundColor: Theme.of(context).colorScheme.primary,
        title: Text(widget.title, style: const TextStyle(color: Colors.white)),
      ),
      body: Form(
        key: formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            buildUsername(),
            const SizedBox(height: 16),
            buildEmail(),
            const SizedBox(height: 32),
            buildPassword(),
            const SizedBox(height: 32),
            buildSubmit(),
          ],
        ),
      ),
    );
  }

  Widget buildUsername() => TextFormField(
        decoration: const InputDecoration(
          labelText: 'Username',
          border: OutlineInputBorder(),
        ),
        validator: (value) {
          if (value == null || value.isEmpty || value.length < 4) {
            return 'Enter at least 4 characters';
          }
          return null;
        },
        maxLength: 30,
        onSaved: (value) => username = value ?? '',
      );

  Widget buildEmail() => TextFormField(
        decoration: const InputDecoration(
          labelText: 'Email',
          border: OutlineInputBorder(),
        ),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Enter an email';
          }
          final regExp = RegExp(r'^[a-zA-Z0-9_.+-]+@[a-zA-Z0-9-]+\.[a-zA-Z0-9-.]+$');
          if (!regExp.hasMatch(value)) {
            return 'Enter a valid email';
          }
          return null;
        },
        keyboardType: TextInputType.emailAddress,
        onSaved: (value) => email = value ?? '',
      );


  Widget buildPassword() => TextFormField(
        decoration: const InputDecoration(
          labelText: 'Password',
          border: OutlineInputBorder(),
        ),
        validator: (value) {
          if (value == null || value.length < 7) {
            return 'Password must be at least 7 characters long';
          }
          return null;
        },
        onSaved: (value) => password = value ?? '',
        obscureText: true,
      );

  Widget buildSubmit() => ButtonWidget(
        text: 'Submit',
        onClicked: () {
          if (formKey.currentState!.validate()) {
            formKey.currentState!.save();

            final message =
                'Username: $username\nEmail: $email\nPassword: $password';

            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(message, style: const TextStyle(fontSize: 18)),
                backgroundColor: Colors.green,
              ),
            );
          }
        },
      );
}
