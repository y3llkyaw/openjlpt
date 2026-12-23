part of 'pages.dart';

class VocabUpdatePage extends StatefulWidget {
  const VocabUpdatePage({super.key, required this.index});
  final int index;

  @override
  State<VocabUpdatePage> createState() => _VocabUpdatePageState();
}

class _VocabUpdatePageState extends State<VocabUpdatePage> {
  late VocabEntity vocab;

  final TextEditingController kanaController = TextEditingController();
  final TextEditingController kanjiController = TextEditingController();
  final TextEditingController chapterController = TextEditingController();
  final TextEditingController meaningController = TextEditingController();
  final TextEditingController noteController = TextEditingController();
  final TextEditingController exampleController = TextEditingController();

  @override
  void initState() {
    LibraryState state = context.read<LibraryBloc>().state;
    if (state is VocabReadyState) {
      vocab = state.viewVocabs[widget.index];
      kanaController.text = vocab.kana;
      kanjiController.text = vocab.kanji;
      chapterController.text = vocab.chapter.toString();
      meaningController.text = vocab.meaning;
      noteController.text = vocab.note ?? "";
      exampleController.text = vocab.example ?? "";

      context.read<UpdateVocabBloc>().add(
        ReadyToEditEvent(originalVocab: vocab),
      );
      super.initState();
    }
  }

  @override
  void dispose() {
    kanaController.dispose();
    kanjiController.dispose();
    chapterController.dispose();
    meaningController.dispose();
    noteController.dispose();
    exampleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Updating the Vocabulary"),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              context.read<LibraryBloc>().add(DeleteVocabEvent(entity: vocab));
              Navigator.pop(context);
            },
            icon: Icon(Icons.delete),
          ),
        ],
      ),
      body: BlocBuilder<UpdateVocabBloc, UpdateVocabState>(
        builder: (context, state) {
          if (state is ReadyToEdit) {
            return SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  spacing: 20,
                  children: [
                    TextField(
                      onChanged: (value) {
                        context.read<UpdateVocabBloc>().add(
                          UpdateKanaEvent(value),
                        );
                      },
                      controller: kanaController,
                      keyboardType: TextInputType.text,
                      decoration: InputDecoration(
                        labelText: "Kana",
                        border: OutlineInputBorder(),
                      ),
                    ),
                    TextField(
                      onChanged: (value) {
                        context.read<UpdateVocabBloc>().add(
                          UpdateKanjiEvent(value),
                        );
                      },
                      controller: kanjiController,
                      keyboardType: TextInputType.text,
                      decoration: InputDecoration(
                        labelText: "Kanji (optional)",
                        border: OutlineInputBorder(),
                      ),
                    ),
                    TextField(
                      onChanged: (value) {
                        context.read<UpdateVocabBloc>().add(
                          UpdateChapterEvent(value),
                        );
                      },
                      controller: chapterController,
                      keyboardType: TextInputType.numberWithOptions(),
                      decoration: InputDecoration(
                        labelText: "Chapter",
                        border: OutlineInputBorder(),
                      ),
                    ),
                    TextField(
                      onChanged: (value) {
                        context.read<UpdateVocabBloc>().add(
                          UpdateMeaningEvent(value),
                        );
                      },
                      maxLines: 2,
                      minLines: 2,
                      controller: meaningController,
                      keyboardType: TextInputType.text,
                      decoration: InputDecoration(
                        labelText: "Meaning",
                        border: OutlineInputBorder(),
                      ),
                    ),
                    TextField(
                      onChanged: (value) {
                        context.read<UpdateVocabBloc>().add(
                          UpdateNoteEvent(value),
                        );
                      },
                      maxLines: 2,
                      minLines: 2,
                      controller: noteController,
                      keyboardType: TextInputType.text,
                      decoration: InputDecoration(
                        labelText: "Note (optional)",
                        border: OutlineInputBorder(),
                      ),
                    ),
                    TextField(
                      onChanged: (value) {
                        context.read<UpdateVocabBloc>().add(
                          UpdateExampleEvent(value),
                        );
                      },
                      maxLines: 3,
                      minLines: 2,
                      controller: exampleController,
                      keyboardType: TextInputType.text,
                      decoration: InputDecoration(
                        labelText: "Example (optional)",
                        border: OutlineInputBorder(),
                      ),
                    ),
                    Wrap(
                      spacing: 10,
                      children: VocabType.values
                          .map(
                            (e) => InputChip(
                              selected: state.updatedVocab.partOfSpeech == e,
                              label: Text(e.name.toString()),
                              onSelected: (value) {
                                context.read<UpdateVocabBloc>().add(
                                  UpdateCategory(e),
                                );
                              },
                            ),
                          )
                          .toList(),
                    ),
                    Column(
                      children: [
                        ListTile(
                          title: Text("Same Meanings"),
                          trailing: CustomSearchAnchor(
                            allVocab: state.allVocabs,
                            bloc: context.read<UpdateVocabBloc>(),
                          ),
                        ),
                        Column(
                          children: state.updatedVocab.sameMeaning
                              .map(
                                (e) => ListTile(
                                  title: Text(e.kana),
                                  subtitle: Text(e.meaning),
                                  trailing: IconButton(
                                    icon: Icon(Icons.link_off),
                                    onPressed: () {
                                      context.read<UpdateVocabBloc>().add(
                                        RemoveSameMeaning(entity: e),
                                      );
                                    },
                                  ),
                                ),
                              )
                              .toList(),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          }
          return SizedBox();
        },
      ),
      floatingActionButton: BlocBuilder<UpdateVocabBloc, UpdateVocabState>(
        builder: (context, state) {
          if (state is ReadyToEdit && state.edited) {
            return FloatingActionButton(
              onPressed: () {
                // context.read<Updat eVocabBloc>().add(SaveVocabularySubmitted());
                LibraryState state = context.read<LibraryBloc>().state;
                UpdateVocabState updatedState = context
                    .read<UpdateVocabBloc>()
                    .state;
                if (state is VocabReadyState && updatedState is ReadyToEdit) {
                  context.read<LibraryBloc>().add(
                    LibraryUpdateVocabUiEvent(
                      vocabs: state.viewVocabs,
                      index: widget.index,
                      updatedVocab: updatedState.updatedVocab,
                    ),
                  );

                  context.read<LibraryBloc>().add(
                    FliterVocabEvent(filter: state.type),
                  );

                  context.read<LibraryBloc>().add(
                    LibraryUpdateVocabDatabaseEvent(
                      vocab: updatedState.updatedVocab,
                      original: updatedState.originalVocab,
                    ),
                  );
                }

                Navigator.pop(context);
              },
              child: const Icon(Icons.save),
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}

class CustomSearchAnchor extends StatelessWidget {
  const new({super.key, required this.allVocab, required this.bloc});
  final List<VocabEntity> allVocab;
  final UpdateVocabBloc bloc;
  @override
  Widget build(BuildContext context) {
    return SearchAnchor(
      builder: (context, SearchController controller) {
        return IconButton(
          icon: const Icon(Icons.search),
          onPressed: () => controller.openView(),
        );
      },
      suggestionsBuilder: (bc, SearchController controller) {
        final keyword = controller.text.toLowerCase();
        List<VocabEntity> filteredItems = [];
        for (VocabEntity vocab in allVocab) {
          if (vocab.kana.contains(keyword) ||
              vocab.kanji.contains(keyword) ||
              vocab.meaning.contains(keyword)) {
            filteredItems.add(vocab);
          } else {
            if (vocab.note != null && vocab.note!.contains(keyword)) {
              filteredItems.add(vocab);
            }
            if (vocab.example != null && vocab.example!.contains(keyword)) {
              filteredItems.add(vocab);
            }
          }
        }

        return filteredItems.map(
          (item) => BlocBuilder<UpdateVocabBloc, UpdateVocabState>(
            bloc: bloc,
            builder: (context, updateState) {
              final isLinked =
                  updateState is ReadyToEdit &&
                  updateState.updatedVocab.sameMeaning.contains(item);
              return ListTile(
                title: Text(item.kana),
                subtitle: Text(item.meaning),
                trailing: IconButton(
                  onPressed: () {
                    bloc.add(
                      isLinked
                          ? RemoveSameMeaning(entity: item)
                          : AddSameMeaning(entity: item),
                    );
                  },
                  icon: Icon(isLinked ? Icons.link_off : Icons.link),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
