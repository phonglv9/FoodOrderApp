import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;
import 'login_page.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool _loading = false;

  final String apiRegisterUrl = "http://10.0.2.2:5000/api/Auth/register";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Đăng ký")),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                Text("Tạo tài khoản mới",
                    style: GoogleFonts.poppins(
                        fontSize: 26, fontWeight: FontWeight.bold)),
                const SizedBox(height: 32),

                // Full Name
                TextFormField(
                  controller: fullNameController,
                  decoration: const InputDecoration(
                    labelText: "Họ và tên",
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) return "Nhập họ tên";
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                // Email
                TextFormField(
                  controller: emailController,
                  decoration: const InputDecoration(
                    labelText: "Email",
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) return "Nhập email";
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                // Phone
                TextFormField(
                  controller: phoneController,
                  decoration: const InputDecoration(
                    labelText: "Số điện thoại",
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 16),

                // Password
                TextFormField(
                  controller: passwordController,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: "Mật khẩu",
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) return "Nhập mật khẩu";
                    if (value.length < 6) return "Mật khẩu ≥ 6 ký tự";
                    return null;
                  },
                ),
                const SizedBox(height: 24),

                _loading
                    ? const CircularProgressIndicator()
                    : SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _register,
                    child: const Text("Đăng ký"),
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text("Đã có tài khoản? "),
                    GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: const Text("Đăng nhập",
                          style: TextStyle(
                              color: Colors.orange,
                              fontWeight: FontWeight.bold)),
                    ),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _register() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _loading = true;
    });

    try {
      final res = await http.post(Uri.parse(apiRegisterUrl),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode({
            "FullName": fullNameController.text.trim(),
            "Email": emailController.text.trim(),
            "PhoneNumber": phoneController.text.trim(),
            "Password": passwordController.text.trim()
          }));

      if (res.statusCode == 200) {
        Fluttertoast.showToast(msg: "Đăng ký thành công");
        Navigator.pop(context); // về login
      } else {
        final msg = jsonDecode(res.body)['message'] ?? "Đăng ký thất bại";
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
