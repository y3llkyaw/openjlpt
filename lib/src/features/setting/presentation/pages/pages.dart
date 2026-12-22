import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:openjlpt/src/core/routes/routes.dart';
import 'package:openjlpt/src/core/utils/utils.dart';

import '../bloc/setting_bloc.dart';

class SettingPage extends StatelessWidget {
  const SettingPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Settings'), centerTitle: true),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        spacing: 20,
        children: [
          BlocBuilder<SettingBloc, SettingState>(
            bloc: context.read<SettingBloc>(),
            builder: (context, state) {
              if (state is SettingReadyState) {
                return SegmentedButton<AppThemeType>(
                  segments: [
                    ButtonSegment(
                      value: AppThemeType.dark,
                      icon: Icon(Icons.dark_mode),
                      label: Text("Dark"),
                    ),
                    ButtonSegment(
                      value: AppThemeType.light,
                      icon: Icon(Icons.light),
                      label: Text("Light"),
                    ),
                    ButtonSegment(
                      value: AppThemeType.system,
                      icon: Icon(Icons.settings),
                      label: Text("System"),
                    ),
                  ],
                  selected: {state.theme},
                  onSelectionChanged: (value) {
                    context.read<SettingBloc>().add(
                      ChangeThemeEvent(value.first),
                    );
                  },
                );
              }
              return SizedBox();
            },
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Column(
              children: [
                ListTile(
                  onTap: () {
                    Navigator.pushNamed(context, RoutesName.createVocab);
                  },
                  leading: Icon(Icons.new_label),
                  title: Text("Create New Vocabulary"),
                  subtitle: Text("add new vocabulary to database"),
                ),
                ListTile(
                  onTap: () {},
                  leading: Icon(Icons.share),
                  title: Text("Share Your Database"),
                  subtitle: Text(
                    "share edited vocabulary database with friends",
                  ),
                ),
                ListTile(
                  onTap: () {},
                  leading: Icon(Icons.info),
                  title: Text("About OpenJLPT"),
                  subtitle: Text("OpenJLPT is free and ad-free learning app."),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
