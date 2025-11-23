import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'register_page.dart';
import 'home_page.dart';
import '../constants/api.dart';
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController emailPhoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool _loading = false;
  final String apiLoginUrl = ApiConstants.login;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  Lottie.asset(
                    'assets/lottie/food.json', // chuẩn bị animation file .json
                    height: 200,
                  ),
                  const SizedBox(height: 16),
                  Text("Welcome Back",
                      style: GoogleFonts.poppins(
                          fontSize: 28, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 32),

                  // Email/Phone
                  TextFormField(
                    controller: emailPhoneController,
                    decoration: const InputDecoration(
                      labelText: "Email hoặc số điện thoại",
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.person),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Vui lòng nhập email hoặc số điện thoại";
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),

                  // Password
                  TextFormField(
                    controller: passwordController,
                    obscureText: true,
                    decoration: const InputDecoration(
                      labelText: "Mật khẩu",
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.lock),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Vui lòng nhập mật khẩu";
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 24),

                  // Login Button
                  _loading
                      ? const CircularProgressIndicator()
                      : SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _login,
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                      child: const Text("Đăng nhập",
                          style: TextStyle(fontSize: 18)),
                    ),
                  ),

                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text("Chưa có tài khoản? "),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => const RegisterPage()));
                        },
                        child: Text("Đăng ký",
                            style: TextStyle(
                                color: Colors.orange[600],
                                fontWeight: FontWeight.bold)),
                      ),
                    ],
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _login() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _loading = true;
    });

    try {
      final res = await http.post(
        Uri.parse(apiLoginUrl),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          "EmailOrPhone": emailPhoneController.text.trim(),
          "Password": passwordController.text.trim(),
        }),
      );

      if (res.statusCode == 200) {
        final data = jsonDecode(res.body);
        final token = data['token'];
        final user = data['user'];

        // Lưu token vào shared_preferences
        SharedPreferences prefs = await SharedPreferences.getInstance();
        await prefs.setString('token', token);
        await prefs.setString('userFullName', user['FullName'] ?? '');
        await prefs.setString('userId', user['Id'] ?? '');

        Fluttertoast.showToast(msg: "Đăng nhập thành công");
        Navigator.pushReplacement(
            context, MaterialPageRoute(builder: (_) => const HomePage()));
      } else {
        final msg = jsonDecode(res.body)['message'] ?? "Đăng nhập thất bại";
        Fluttertoast.showToast(msg: msg);
      }
    } catch (e) {
      Fluttertoast.showToast(msg: "Lỗi kết nối: $e");
    } finally {
      setState(() {
        _loading = false;
      });
    }
  }
}
