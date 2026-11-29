import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'presentation/HomeScreen/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 800;
        return ScreenUtilInit(
          // Set mobile design size to 390x844 (like iPhone 14)
          // and desktop design size to 1440x900
          designSize: isMobile ? const Size(390, 844) : const Size(1440, 900),
          minTextAdapt: true,
          splitScreenMode: true,
          builder: (context, child) {
            return MaterialApp(
              title: 'Md. Roman Dewan - Portfolio',
              debugShowCheckedModeBanner: false,
              theme: ThemeData(
                brightness: Brightness.dark,
                scaffoldBackgroundColor: const Color(0xFF050B14),
                primaryColor: const Color(0xFF00FFFF),
                textTheme: GoogleFonts.poppinsTextTheme(
                  Theme.of(context).textTheme,
                ).apply(bodyColor: Colors.white, displayColor: Colors.white),
              ),
              home: const HomeScreen(),
            );
          },
        );
      },
    );
  }
}
