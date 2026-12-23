import 'package:material_ui/material_ui.dart';
import 'package:portfolio/app/theme.dart';
import 'package:portfolio/common/constant/constants.dart';
import 'package:portfolio/common/wrapper/multi_bloc_wrapper.dart';
import 'package:portfolio/common/wrapper/multi_repository_wrapper.dart';
import 'package:portfolio/features/home/screen/home_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryWrapper(
      child: MultiBlocWrapper(
        child: MaterialApp(
          title: Constants.appTitle,
          debugShowCheckedModeBanner: false,
          theme: CustomTheme.lightTheme,
          home: const HomeScreen(),
        ),
      ),
    );
  }
}
