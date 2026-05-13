import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/header_widget.dart'; // PlayerData defined here

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController namaController = TextEditingController();
  final TextEditingController levelController = TextEditingController();
  final TextEditingController rankController = TextEditingController();
  final TextEditingController jobController = TextEditingController();

  static const Color skyBlue = Color(0xFFBAE6FD);
  static const Color skyBlueDark = Color(0xFF0EA5E9);
  static const Color skyBlueMid = Color(0xFF38BDF8);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F9FF),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 40),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 40),
                Text(
                  "Guard's\nIdentification\nCheck",
                  style: GoogleFonts.cinzelDecorative(
                    textStyle: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: skyBlueDark,
                      height: 1.3,
                    ),
                  ),
                ),
                const SizedBox(height: 32),

                // Nama
                _buildLabel("State Your Name"),
                const SizedBox(height: 6),
                _buildField(
                  controller: namaController,
                  hint: "Identify yourself, traveler...",
                  validator: (val) {
                    if (val == null || val.trim().isEmpty) {
                      return "Don't stand there silent! Fill out the scroll or move along.";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),

                // Level
                _buildLabel("Level of Attainment"),
                const SizedBox(height: 6),
                _buildField(
                  controller: levelController,
                  hint: "Show us the fruits of your labor...",
                  keyboardType: TextInputType.number,
                  validator: (val) {
                    if (val == null || val.trim().isEmpty) {
                      return "Don't stand there silent! Fill out the scroll or move along.";
                    }
                    final n = int.tryParse(val.trim());
                    if (n == null) {
                      return "Your Level cannot be written in letters. Numbers only!";
                    }
                    if (n < 0) {
                      return "Your Level cannot be a negative value.";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),

                // Rank / Pangkat
                _buildLabel("Guild Rank"),
                const SizedBox(height: 6),
                _buildField(
                  controller: rankController,
                  hint: "What is your place among the adventurers?",
                  validator: (val) {
                    if (val == null || val.trim().isEmpty) {
                      return "Don't stand there silent! Fill out the scroll or move along.";
                    }
                    final onlyLetters = RegExp(r'^[a-zA-Z]+$');
                    if (!onlyLetters.hasMatch(val.trim())) {
                      return "The Guild only recognizes ranks from A through F.";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),

                // Pekerjaan / Job Class
                _buildLabel("Job Class"),
                const SizedBox(height: 6),
                _buildField(
                  controller: jobController,
                  hint: "Tell us your path to glory...",
                  validator: (val) {
                    if (val == null || val.trim().isEmpty) {
                      return "Don't stand there silent! Fill out the scroll or move along.";
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 40),

                // Button
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: skyBlueDark,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 4,
                    ),
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        final nama = namaController.text.trim();
                        final level = int.parse(levelController.text.trim());
                        final rank = rankController.text.trim().toUpperCase();
                        final job = jobController.text.trim();

                        Navigator.pushReplacementNamed(
                          context,
                          '/home',
                          arguments: PlayerData(
                            name: nama,
                            level: level,
                            rank: rank,
                            job: job,
                          ),
                        );
                      }
                    },
                    child: Text(
                      "Access the Guild",
                      style: GoogleFonts.cinzelDecorative(
                        textStyle: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontWeight: FontWeight.w600,
        fontSize: 14,
        color: Color(0xFF075985),
      ),
    );
  }

  Widget _buildField({
    required TextEditingController controller,
    required String hint,
    TextInputType keyboardType = TextInputType.text,
    required String? Function(String?) validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      style: const TextStyle(fontSize: 14, color: Color(0xFF0C4A6E)),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: Colors.blueGrey.shade300, fontSize: 13),
        filled: true,
        fillColor: Colors.white,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.blue.shade200),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.blue.shade200),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide:
              const BorderSide(color: Color(0xFF0EA5E9), width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Colors.redAccent),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Colors.redAccent, width: 2),
        ),
        errorStyle: const TextStyle(
          color: Colors.redAccent,
          fontSize: 11.5,
        ),
      ),
      validator: validator,
    );
  }
}
