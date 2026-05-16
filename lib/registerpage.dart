import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CreateAccountPage extends StatefulWidget {
  const CreateAccountPage({super.key});

  @override
  State<CreateAccountPage> createState() => _CreateAccountPageState();
}

class _CreateAccountPageState extends State<CreateAccountPage> {
  bool _obscurePassword = true;
  bool _obscureConfirm = true;
  bool _isLoading = false;
  String? _errorMessage;

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  bool _isValidEmail(String email) =>
      RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);

  bool get _passwordsMatch =>
      _passwordController.text == _confirmController.text;

  Future<void> _createAccount() async {
    setState(() => _errorMessage = null);

    final name = _nameController.text.trim();
    final email = _emailController.text.trim();
    final password = _passwordController.text;
    final confirm = _confirmController.text;

    if (name.isEmpty) {
      setState(() => _errorMessage = 'Please enter your full name.');
      return;
    }
    if (email.isEmpty || !_isValidEmail(email)) {
      setState(() => _errorMessage = 'Please enter a valid email.');
      return;
    }
    if (password.length < 8) {
      setState(() => _errorMessage = 'Password must be at least 8 characters.');
      return;
    }
    if (!RegExp(r'(?=.*[A-Z])').hasMatch(password)) {
      setState(() => _errorMessage = 'Password must contain at least one uppercase letter.');
      return;
    }
    if (!RegExp(r'(?=.*[0-9])').hasMatch(password)) {
      setState(() => _errorMessage = 'Password must contain at least one number.');
      return;
    }
    if (password != confirm) {
      setState(() => _errorMessage = 'Passwords do not match.');
      return;
    }

    setState(() => _isLoading = true);
    try {
      final cred = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);
      await cred.user?.updateDisplayName(name);

            // Send verification email
      await cred.user?.sendEmailVerification();

      // Save first name to SharedPreferences for profile display
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('user_name', name.split(' ').first);

      // Sign out until they verify
      await FirebaseAuth.instance.signOut();

      if (mounted) {
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (_) => AlertDialog(
            backgroundColor: const Color(0xFFFFFDE7),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            title: const Text('Verify Your Email',
                style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1E5CB3))),
            content: Text(
              'A verification link has been sent to $email. Please check your inbox (and spam folder) before signing in.',
              style: const TextStyle(color: Colors.black54, fontSize: 13),
            ),
            actions: [
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  Navigator.pushNamedAndRemoveUntil(
                      context, '/login', (r) => false);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1E5CB3),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20)),
                ),
                child: const Text('Go to Login',
                    style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        );
      }
    } on FirebaseAuthException catch (e) {
      setState(() {
        switch (e.code) {
          case 'email-already-in-use':
            _errorMessage = 'An account already exists for this email.';
            break;
          case 'weak-password':
            _errorMessage = 'Password is too weak.';
            break;
          case 'invalid-email':
            _errorMessage = 'Invalid email address format.';
            break;
          case 'network-request-failed':
            _errorMessage = 'Network error. Check your connection.';
            break;
          default:
            _errorMessage = 'Registration failed. Please try again.';
        }
      });
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _showVerificationSentDialog(String email) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        backgroundColor: const Color(0xFFFFFDE7),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text(
          'Verify Your Email',
          style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1E5CB3)),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'A verification link has been sent to:',
              style: const TextStyle(color: Colors.black54, fontSize: 13),
            ),
            const SizedBox(height: 6),
            Text(
              email,
              style: const TextStyle(
                  color: Colors.black87, fontWeight: FontWeight.bold, fontSize: 13),
            ),
            const SizedBox(height: 12),
            const Text(
              'Please verify your email before signing in. Check your spam folder if you don\'t see it.',
              style: TextStyle(color: Colors.black54, fontSize: 12),
            ),
          ],
        ),
        actions: [
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pushNamedAndRemoveUntil(
                  context, '/login', (r) => false);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF1E5CB3),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20)),
            ),
            child: const Text('Go to Login', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final passwordsMatch = _passwordController.text.isEmpty ||
        _confirmController.text.isEmpty ||
        _passwordsMatch;

    return Scaffold(
      backgroundColor: const Color(0xFFFFF9C4),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.arrow_back, color: Color(0xFF1E5CB3), size: 18),
                    SizedBox(width: 4),
                    Text("Back",
                        style: TextStyle(color: Color(0xFF1E5CB3), fontSize: 14)),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              const Text("Create account",
                  style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1E5CB3))),
              const SizedBox(height: 4),
              const Text("Join us today — it's free",
                  style: TextStyle(fontSize: 13, color: Colors.black54)),

              const SizedBox(height: 24),

              Row(
                children: [
                  _TabItem(
                      label: "Sign in",
                      isActive: false,
                      onTap: () => Navigator.pop(context)),
                  const SizedBox(width: 24),
                  _TabItem(label: "Create account", isActive: true, onTap: () {}),
                ],
              ),

              const SizedBox(height: 28),

              if (_errorMessage != null)
                Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  decoration: BoxDecoration(
                    color: Colors.red.shade50,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.red.shade200),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.error_outline, color: Colors.red.shade400, size: 16),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(_errorMessage!,
                            style: TextStyle(fontSize: 12, color: Colors.red.shade700)),
                      ),
                    ],
                  ),
                ),

              _FieldLabel("FULL NAME"),
              const SizedBox(height: 8),
              _buildTextField(
                  controller: _nameController,
                  hint: "Angelica Borromeo",
                  icon: Icons.person_outline),

              const SizedBox(height: 20),

              _FieldLabel("EMAIL"),
              const SizedBox(height: 8),
              _buildTextField(
                  controller: _emailController,
                  hint: "your@email.com",
                  icon: Icons.email_outlined,
                  keyboardType: TextInputType.emailAddress),

              const SizedBox(height: 20),

              _FieldLabel("PASSWORD"),
              const SizedBox(height: 4),
              Text(
                'Min. 8 characters, one uppercase letter, one number',
                style: TextStyle(fontSize: 11, color: Colors.brown.shade400),
              ),
              const SizedBox(height: 6),
              _buildPasswordField(
                  controller: _passwordController,
                  hint: "Min. 8 characters",
                  obscure: _obscurePassword,
                  onToggle: () =>
                      setState(() => _obscurePassword = !_obscurePassword)),

              const SizedBox(height: 20),

              _FieldLabel("CONFIRM PASSWORD"),
              const SizedBox(height: 8),
              _buildPasswordField(
                  controller: _confirmController,
                  hint: "Repeat password",
                  obscure: _obscureConfirm,
                  onToggle: () =>
                      setState(() => _obscureConfirm = !_obscureConfirm),
                  hasError: !passwordsMatch),

              if (!passwordsMatch)
                Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Row(
                    children: [
                      Icon(Icons.warning_amber_rounded,
                          size: 14, color: Colors.red.shade400),
                      const SizedBox(width: 4),
                      Text('Passwords do not match',
                          style: TextStyle(
                              fontSize: 11, color: Colors.red.shade500)),
                    ],
                  ),
                ),

              const SizedBox(height: 32),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _createAccount,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1E5CB3),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30)),
                  ),
                  child: _isLoading
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                              color: Colors.white, strokeWidth: 2))
                      : const Text("Create Account",
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold)),
                ),
              ),

              const SizedBox(height: 20),

              Center(
                child: RichText(
                  text: TextSpan(
                    text: "Already have one? ",
                    style: const TextStyle(color: Colors.black54, fontSize: 13),
                    children: [
                      WidgetSpan(
                        child: GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: const Text("Sign in",
                              style: TextStyle(
                                color: Color(0xFF1E5CB3),
                                fontWeight: FontWeight.bold,
                                fontSize: 13,
                              )),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _FieldLabel(String text) => Text(text,
      style: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.bold,
          color: Colors.brown,
          letterSpacing: 1.2));

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      onChanged: (_) => setState(() {}),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.black38),
        prefixIcon: Icon(icon, color: Colors.brown),
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(vertical: 14),
        border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(color: Colors.brown.shade200)),
        enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(color: Colors.brown.shade200)),
        focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: Color(0xFF1E5CB3))),
      ),
    );
  }

  Widget _buildPasswordField({
    required TextEditingController controller,
    required String hint,
    required bool obscure,
    required VoidCallback onToggle,
    bool hasError = false,
  }) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      onChanged: (_) => setState(() {}),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.black38),
        prefixIcon: const Icon(Icons.lock_outline, color: Colors.brown),
        suffixIcon: GestureDetector(
          onTap: onToggle,
          child: Icon(
            obscure ? Icons.visibility_off_outlined : Icons.visibility_outlined,
            color: Colors.brown,
          ),
        ),
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(vertical: 14),
        border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(
                color: hasError ? Colors.red.shade300 : Colors.brown.shade200)),
        enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(
                color: hasError ? Colors.red.shade300 : Colors.brown.shade200)),
        focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(
                color: hasError ? Colors.red : const Color(0xFF1E5CB3))),
      ),
    );
  }
}

class _TabItem extends StatelessWidget {
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const _TabItem({required this.label, required this.isActive, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Text(label,
              style: TextStyle(
                  fontSize: 14,
                  fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
                  color: isActive ? Colors.brown : Colors.black45)),
          const SizedBox(height: 4),
          if (isActive) Container(height: 2, width: 60, color: Colors.brown),
        ],
      ),
    );
  }
}