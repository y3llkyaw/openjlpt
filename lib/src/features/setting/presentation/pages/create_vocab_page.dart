import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:openjlpt/src/core/utils/utils.dart';
import 'package:openjlpt/src/features/setting/presentation/bloc/bloc/create_vocab_bloc.dart';
import 'package:openjlpt/src/features/setting/presentation/bloc/setting_bloc.dart';

class CreateVocabPage extends StatefulWidget {
  const new({super.key});

  @override
  State<CreateVocabPage> createState() => _CreateVocabPageState();
}

class _CreateVocabPageState extends State<CreateVocabPage> {
  final TextEditingController kanaController = TextEditingController();
  final TextEditingController kanjiController = TextEditingController();
  final TextEditingController chapterController = TextEditingController();
  final TextEditingController meaningController = TextEditingController();
  final TextEditingController noteController = TextEditingController();
  final TextEditingController exampleController = TextEditingController();

  @override
  void initState() {
    chapterController.text = "0";
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Create New Vocabulary")),
      body: BlocBuilder<CreateVocabBloc, CreateVocabState>(
        builder: (context, state) {
          if (state is CreateVocabReady) {
            return SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  spacing: 20,
                  children: [
                    TextField(
                      onChanged: (value) {
                        context.read<CreateVocabBloc>().add(
                          UpdateKanaEvent(value),
                        );
                      },
                      controller: kanaController,
                      keyboardType: TextInputType.text,
                      decoration: InputDecoration(
                        labelText: "Kana *",
                        border: OutlineInputBorder(),
                      ),
                    ),
                    TextField(
                      onChanged: (value) {
                        context.read<CreateVocabBloc>().add(
                          UpdateKanjiEvent(value),
                        );
                      },
                      controller: kanjiController,
                      keyboardType: TextInputType.text,
                      decoration: InputDecoration(
                        labelText: "Kanji",
                        border: OutlineInputBorder(),
                      ),
                    ),
                    TextField(
                      onChanged: (value) {
                        context.read<CreateVocabBloc>().add(
                          UpdateChapterEvent(value),
                        );
                      },
                      controller: chapterController,
                      keyboardType: TextInputType.numberWithOptions(),
                      decoration: InputDecoration(
                        labelText: "Chapter *",
                        border: OutlineInputBorder(),
                      ),
                    ),
                    TextField(
                      onChanged: (value) {
                        context.read<CreateVocabBloc>().add(
                          UpdateMeaningEvent(value),
                        );
                      },
                      maxLines: 2,
                      minLines: 2,
                      controller: meaningController,
                      keyboardType: TextInputType.text,
                      decoration: InputDecoration(
                        labelText: "Meaning *",
                        border: OutlineInputBorder(),
                      ),
                    ),
                    TextField(
                      onChanged: (value) {
                        context.read<CreateVocabBloc>().add(
                          UpdateNoteEvent(value),
                        );
                      },
                      maxLines: 2,
                      minLines: 2,
                      controller: noteController,
                      keyboardType: TextInputType.text,
                      decoration: InputDecoration(
                        labelText: "Note",
                        border: OutlineInputBorder(),
                      ),
                    ),
                    TextField(
                      onChanged: (value) {
                        context.read<CreateVocabBloc>().add(
                          UpdateExampleEvent(value),
                        );
                      },
                      maxLines: 3,
                      minLines: 2,
                      controller: exampleController,
                      keyboardType: TextInputType.text,
                      decoration: InputDecoration(
                        labelText: "Example",
                        border: OutlineInputBorder(),
                      ),
                    ),
                    Wrap(
                      spacing: 10,
                      children: VocabType.values
                          .map(
                            (e) => InputChip(
                              selected: state.vocab.partOfSpeech == e.name,
                              label: Text(e.name.toString()),
                              onSelected: (value) {
                                context.read<CreateVocabBloc>().add(
                                  UpdateCategoryEvent(e),
                                );
                              },
                            ),
                          )
                          .toList(),
                    ),
                    ElevatedButton.icon(
                      onPressed: state.isLegal
                          ? () {
                              context.read<SettingBloc>().add(
                                SubmitCreateEvent(state.vocab),
                              );
                            }
                          : null,
                      label: Text("Add New Vocabulary"),
                      icon: Icon(Icons.new_label),
                    ),
                  ],
                ),
              ),
            );
          }
          return SizedBox();
        },
      ),
    );
  }
}
