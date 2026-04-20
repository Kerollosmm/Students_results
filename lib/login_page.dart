import 'package:flutter/material.dart';
import 'result_page.dart'; // Create this page to show results

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  LoginPageState createState() => LoginPageState();
}

class LoginPageState extends State<LoginPage> {
  final _idController = TextEditingController();
  bool loading = false;
  // Add this state variable to manage the selected option
  String _selectedOption = "إعدادي وثانوي"; // Default option

  Future<void> _login() async {
    try {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
              builder: (context) =>
                   ResultPage(studentID: _idController.text, selectedOption: _selectedOption)), // Redirect to results page
        );
      }
    } catch (e) {
      // Login failure handled silently or via UI
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Padding(
            padding: const EdgeInsets.all(4.0),
            child: Form(
              child: Column(children: [
                const Center(
                  child: SizedBox(
                      width: 150,
                      height: 150,
                      child: CircleAvatar(
                        backgroundImage: AssetImage(
                            "assets/logo.jpeg"
                        ),
                      )
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
                TextFormField(
                  decoration: InputDecoration(
                    hintTextDirection: TextDirection.rtl,
                    hintText: "أدخل رقم الكارنيه",
                    enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15)),
                    focusedBorder: OutlineInputBorder(
                        borderSide: const BorderSide(
                          color: Colors.red,
                        ),
                        borderRadius: BorderRadius.circular(15)),
                  ),
                  textInputAction: TextInputAction.done,
                  controller: _idController,
                  //obscureText: true,
                ),
                const SizedBox(
                  height: 50,
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: RadioListTile<String>(
                            title: const Text("إعدادي وثانوي"),
                            value: "إعدادي وثانوي",
                            groupValue: _selectedOption,
                            onChanged: (value) {
                              setState(() {
                                _selectedOption = value!;
                              });
                            },
                          ),
                        ),
                        Expanded(
                          child: RadioListTile<String>(
                            title: const Text("ثانوي وجامعة"),
                            value: "ثانوي وجامعة",
                            groupValue: _selectedOption,
                            onChanged: (value) {
                              setState(() {
                                _selectedOption = value!;
                              });
                            },
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(
                  height: 50,
                ),
                loading
                    ? const CircularProgressIndicator()
                    : SizedBox(
                        height: 50,
                        width: 100,
                        child: ElevatedButton(
                            onPressed: () async {
                              setState(() {
                                loading = true;
                              });
                              _login();
                              setState(() {
                                loading = false;
                              });
                            },
                            child: const Text(
                              "login",
                              style: TextStyle(color: Colors.red),
                            )),
                      ),
                const SizedBox(
                  height: 50,
                ),
              ]),
            )));
  }
}
