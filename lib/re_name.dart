import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:openjlpt/src/core/utils/utils.dart';
import 'package:openjlpt/src/features/setting/presentation/bloc/setting_bloc.dart';

import 'src/core/config/config.dart';

import 'package:material_ui/material_ui.dart';

import 'src/core/routes/routes.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';

class RootApp extends StatefulWidget {
  const RootApp({super.key});

  @override
  State<RootApp> createState() => _RootAppState();
}

class _RootAppState extends State<RootApp> {
  @override
  void initState() {
    context.read<SettingBloc>().add(GetSettingReadyEvent());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    // You can replace this with a custom TextTheme or google_fonts TextTheme
    final brightness = MediaQuery.platformBrightnessOf(context);
    final isDarkMode = brightness == Brightness.dark;

    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, ch) => DismissKeyboard(
        child: BlocBuilder<SettingBloc, SettingState>(
          bloc: context.read<SettingBloc>(),
          builder: (context, state) {
            // print(state.runtimeType);
            if (state is SettingReadyState) {
              return MaterialApp(
                theme: state.theme == AppThemeType.dark
                    ? ThemeData.dark()
                    : state.theme == AppThemeType.light
                    ? ThemeData.light()
                    : isDarkMode
                    ? ThemeData.dark()
                    : ThemeData.light(),
                debugShowCheckedModeBanner: false,
                initialRoute: RoutesName.initial,
                onGenerateRoute: AppRoute.generate,
              );
            }
            return MaterialApp(
              theme: ThemeData.light(),
              debugShowCheckedModeBanner: false,
              initialRoute: RoutesName.initial,
              onGenerateRoute: AppRoute.generate,
            );
          },
        ),
      ),
    );
  }
}
