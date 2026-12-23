import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:material_ui/material_ui.dart';
import 'package:openjlpt/src/features/home/presentation/pages/pages.dart';
import 'package:openjlpt/src/features/library/presentation/bloc/library_bloc.dart';
import 'package:openjlpt/src/features/library/presentation/bloc/updateVocabbloc/update_vocab_bloc.dart';
import 'package:openjlpt/src/features/library/presentation/pages/pages.dart';
import 'package:openjlpt/src/features/review/presentation/bloc/review_bloc.dart';
import 'package:openjlpt/src/features/review/presentation/pages/pages.dart';
import 'package:openjlpt/src/features/setting/presentation/bloc/bloc/create_vocab_bloc.dart';
import 'package:openjlpt/src/features/setting/presentation/bloc/setting_bloc.dart';
import 'package:openjlpt/src/features/setting/presentation/pages/create_vocab_page.dart';
import 'package:openjlpt/src/features/setting/presentation/pages/pages.dart';

import '/src/core/error/error.dart';
import 'routes.dart';

class AppRoute {
  static const initial = RoutesName.initial;
  static final missingArgs = MaterialPageRoute(
    builder: (context) {
      return Scaffold(appBar: AppBar(title: Text("Bro Missing Args")));
    },
  );

  static Route<dynamic> generate(RouteSettings? settings) {
    final getIt = GetIt.instance;

    switch (settings?.name) {
      case RoutesName.initial:
        return MaterialPageRoute(
          settings: settings,
          builder: (context) => HomePage(),
        );
      // return const PageFadeTransition(child: HomePage()).build;

      case RoutesName.library:
        return MaterialPageRoute(
          settings: settings,
          builder: (context) => BlocProvider(
            create: (context) =>
                getIt<LibraryBloc>()..add(const GetAllChaperEvent()),
            child: LibraryPage(),
          ),
        );

      case RoutesName.vocabs:
        if (settings != null && settings.arguments != null) {
          final lessonNumber = settings.arguments as int;
          return MaterialPageRoute(
            settings: settings,
            builder: (context) => BlocProvider(
              create: (context) => getIt<LibraryBloc>()
                ..add(LibraryGetVocabsByChapterEvent(chapter: lessonNumber)),
              child: VocabViewPage(lessonNumber: lessonNumber),
            ),
          );
        }
        return missingArgs;

      case RoutesName.vocabUpdate:
        if (settings!.arguments != null) {
          final args = settings.arguments as List<dynamic>;

          return MaterialPageRoute(
            settings: settings,
            builder: (context) => MultiBlocProvider(
              providers: [
                BlocProvider.value(value: args[2] as LibraryBloc),
                BlocProvider(create: (context) => UpdateVocabBloc()),
              ],
              child: VocabUpdatePage(index: args[1] as int),
            ),
          );
        }
        return missingArgs;
      case RoutesName.setting:
        return MaterialPageRoute(
          builder: (context) => BlocProvider.value(
            value: context.read<SettingBloc>()..add(GetSettingReadyEvent()),
            child: SettingPage(),
          ),
        );
      case RoutesName.createVocab:
        return MaterialPageRoute(
          builder: (context) => BlocProvider(
            create: (context) => CreateVocabBloc()..add(GetReadyEvent()),
            child: CreateVocabPage(),
          ),
        );
      case RoutesName.review:
        return MaterialPageRoute(
          builder: (context) => BlocProvider(
            create: (context) =>
                getIt<ReviewBloc>()..add(GetReviewReadyEvent()),
            child: ReviewPage(),
          ),
        );
      default:
        // If there is no such named route in the switch statement
        throw const RouteException('Route not found!');
    }
  }
}
