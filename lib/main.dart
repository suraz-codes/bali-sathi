import 'package:material_ui/material_ui.dart';

// This is the starting point of the Bali Sathi app.
void main() {
  runApp(const BaliSathiApp());
}

// Supported languages for Bali Sathi.
enum AppLanguage {
  nepali,
  tharu,
  english;

  String get buttonLabel {
    switch (this) {
      case AppLanguage.nepali:
        return 'नेपाली';
      case AppLanguage.tharu:
        return 'थारु';
      case AppLanguage.english:
        return 'English';
    }
  }

  String get greeting {
    switch (this) {
      case AppLanguage.nepali:
        return 'नमस्ते किसान साथी!';
      case AppLanguage.tharu:
        return 'राम राम किसान संगहारी!';
      case AppLanguage.english:
        return 'Hello, Farmer Friend!';
    }
  }

  String get photoButtonTitle {
    switch (this) {
      case AppLanguage.nepali:
        return 'गोलभेडाको फोटो खिच्नुस्';
      case AppLanguage.tharu:
        return 'टमाटर के फोटो खिचो';
      case AppLanguage.english:
        return 'Take Tomato Photo';
    }
  }

  String get photoButtonSubtitle {
    switch (this) {
      case AppLanguage.nepali:
        return 'रोग थाहा पाउनुस्';
      case AppLanguage.tharu:
        return 'रोग पत्ता लगाओ';
      case AppLanguage.english:
        return 'Find disease';
    }
  }

  String get galleryButtonTitle {
    switch (this) {
      case AppLanguage.nepali:
        return 'ग्यालरीबाट फोटो छान्नुस्';
      case AppLanguage.tharu:
        return 'ग्यालरी से फोटो छानो';
      case AppLanguage.english:
        return 'Choose from Gallery';
    }
  }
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

// The screen where farmers choose their preferred language.
class LanguageSelectionScreen extends StatelessWidget {
  const LanguageSelectionScreen({super.key});

  // Opens the Home screen with the chosen language.
  void _openHome(BuildContext context, AppLanguage language) {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => HomeScreen(language: language),
      ),
    );
  }

  // Builds one tall, easy-to-tap green button for a language option.
  Widget _buildLanguageButton({
    required BuildContext context,
    required AppLanguage language,
  }) {
    return SizedBox(
      width: double.infinity,
      height: 88,
      child: ElevatedButton(
        onPressed: () => _openHome(context, language),
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF2E7D32),
          foregroundColor: Colors.white,
          elevation: 3,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        child: Text(
          language.buttonLabel,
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
                language: AppLanguage.nepali,
              ),
              const SizedBox(height: 20),
              _buildLanguageButton(
                context: context,
                language: AppLanguage.tharu,
              ),
              const SizedBox(height: 20),
              _buildLanguageButton(
                context: context,
                language: AppLanguage.english,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// The simple Home screen with one main button to take a tomato photo.
class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.language,
  });

  final AppLanguage language;

  void _openLanguageScreen(BuildContext context) {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => const LanguageSelectionScreen(),
      ),
    );
  }

  void _openCameraPlaceholder(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => const CameraPlaceholderScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            children: [
              // Small language switch button in the top right corner.
              Align(
                alignment: Alignment.centerRight,
                child: OutlinedButton.icon(
                  onPressed: () => _openLanguageScreen(context),
                  icon: const Icon(Icons.language, size: 20),
                  label: Text(
                    language.buttonLabel,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFF1B5E20),
                    side: const BorderSide(color: Color(0xFF2E7D32)),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 8,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),

              // Centered greeting and one very big green camera button.
              Expanded(
                child: Center(
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          language.greeting,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1B5E20),
                          ),
                        ),
                        const SizedBox(height: 40),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () => _openCameraPlaceholder(context),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF2E7D32),
                              foregroundColor: Colors.white,
                              elevation: 4,
                              padding: const EdgeInsets.all(24),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(24),
                              ),
                            ),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(
                                  Icons.camera_alt,
                                  size: 64,
                                  color: Colors.white,
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  language.photoButtonTitle,
                                  textAlign: TextAlign.center,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 28,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          language.photoButtonSubtitle,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 18,
                            color: Colors.black54,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 28),
                        SizedBox(
                          width: double.infinity,
                          child: OutlinedButton.icon(
                            onPressed: () => _openCameraPlaceholder(context),
                            icon: const Icon(Icons.photo_library, size: 28),
                            label: Text(
                              language.galleryButtonTitle,
                              textAlign: TextAlign.center,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: const Color(0xFF1B5E20),
                              side: const BorderSide(
                                color: Color(0xFF2E7D32),
                                width: 1.5,
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 16,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Placeholder page shown until the camera feature is added.
class CameraPlaceholderScreen extends StatelessWidget {
  const CameraPlaceholderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF1B5E20),
        elevation: 0,
      ),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Photo khichne page chadai aaudai cha',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1B5E20),
                  ),
                ),
                const SizedBox(height: 32),
                SizedBox(
                  width: 180,
                  height: 56,
                  child: ElevatedButton.icon(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.arrow_back, size: 24),
                    label: const Text(
                      'Back',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF2E7D32),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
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
}
