import 'package:material_ui/material_ui.dart';

// This is the starting point of the Bali Sathi app.
void main() {
  runApp(const BaliSathiApp());
}

// The root widget that sets up the app name and theme.
class BaliSathiApp extends StatelessWidget {
  const BaliSathiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bali Sathi',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF2E7D32)),
        useMaterial3: true,
      ),
      home: const LanguageSelectionScreen(),
    );
  }
}

// The single screen where farmers choose their preferred language.
class LanguageSelectionScreen extends StatelessWidget {
  const LanguageSelectionScreen({super.key});

  // Shows a clear message at the bottom when a language button is tapped.
  void _showSelectedMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          content: Text(
            message,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
          ),
          duration: const Duration(seconds: 3),
        ),
      );
  }

  // Builds one tall, easy-to-tap green button for a language option.
  Widget _buildLanguageButton({
    required BuildContext context,
    required String label,
    required String selectedMessage,
  }) {
    return SizedBox(
      width: double.infinity,
      height: 88,
      child: ElevatedButton(
        onPressed: () => _showSelectedMessage(context, selectedMessage),
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF2E7D32),
          foregroundColor: Colors.white,
          elevation: 3,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        child: Text(
          label,
          style: const TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Clean white background for high contrast and easy reading.
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 36),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Big app title at the top center.
              const Text(
                'Bali Sathi',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 38,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1B5E20),
                ),
              ),
              const SizedBox(height: 8),

              // Small location text below the title.
              const Text(
                'Lamahi, Dang',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.black54,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 48),

              // Three very big green buttons stacked one below another.
              _buildLanguageButton(
                context: context,
                label: 'नेपाली',
                selectedMessage: 'You selected Nepali',
              ),
              const SizedBox(height: 20),
              _buildLanguageButton(
                context: context,
                label: 'थारु',
                selectedMessage: 'You selected Tharu',
              ),
              const SizedBox(height: 20),
              _buildLanguageButton(
                context: context,
                label: 'English',
                selectedMessage: 'You selected English',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
