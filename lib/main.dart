import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'presentation/HomeScreen/home_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final baseTextTheme = ThemeData.dark().textTheme;

    return MaterialApp(
      title: 'Md. Roman Dewan - Flutter Developer',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF050B14),
        primaryColor: const Color(0xFF00FFFF),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF00FFFF),
          secondary: Color(0xFFD500F9),
          surface: Color(0xFF0A111C),
        ),
        textSelectionTheme: TextSelectionThemeData(
          cursorColor: const Color(0xFF00FFFF),
          selectionColor: const Color(0xFF00FFFF).withValues(alpha: 0.25),
          selectionHandleColor: const Color(0xFF00FFFF),
        ),
        scrollbarTheme: ScrollbarThemeData(
          thumbColor: WidgetStatePropertyAll(
            const Color(0xFF00FFFF).withValues(alpha: 0.35),
          ),
          radius: const Radius.circular(8),
          thickness: const WidgetStatePropertyAll(6),
        ),
        textTheme: GoogleFonts.poppinsTextTheme(
          baseTextTheme,
        ).apply(bodyColor: Colors.white, displayColor: Colors.white),
      ),
      home: const HomeScreen(),
    );
  }
}
