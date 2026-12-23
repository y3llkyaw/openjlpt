import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:openjlpt/src/core/routes/routes.dart';
import 'package:openjlpt/src/core/utils/utils.dart';
import 'package:openjlpt/src/features/library/domain/entities/entities.dart';
import 'package:openjlpt/src/features/library/presentation/bloc/library_bloc.dart';
import 'package:openjlpt/src/features/library/presentation/bloc/updateVocabbloc/update_vocab_bloc.dart';
import 'package:openjlpt/src/features/library/presentation/widgets/widgets.dart';
import 'package:skeletonizer/skeletonizer.dart';
part 'vocab_update_page.dart';

class LibraryPage extends StatelessWidget {
  const LibraryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Library Page'), centerTitle: true),
      body: BlocBuilder<LibraryBloc, LibraryState>(
        builder: (context, state) {
          if (state is ChaperReady) {
            return _buildChaperReady(state.chapters);
          } else if (state is LoadingVocab) {
            return skeletonListView();
          }
          return SizedBox();
        },
      ),
    );
  }

  Widget _buildChaperReady(List<int> chapter) {
    return ListView.builder(
      itemCount: chapter.length,
      itemBuilder: (context, index) {
        return ListTile(
          contentPadding: EdgeInsets.symmetric(horizontal: 20),
          onTap: () {
            Navigator.pushNamed(
              context,
              RoutesName.vocabs,
              arguments: chapter[index],
            );
          },
          title: Text('Chapter ${chapter[index]} '),
          subtitle: Text('${chapter[index]} vocabs'),
          trailing: Icon(Icons.chevron_right),
        );
      },
    );
  }
}

class VocabViewPage extends StatelessWidget {
  const new({super.key, required this.lessonNumber});
  final int lessonNumber;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(title: Text("Lesson $lessonNumber"), centerTitle: true),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            title: Text("Chapter $lessonNumber"),
            actions: [
              IconButton(onPressed: () {}, icon: Icon(Icons.list)),
              PopupMenuButton<String>(
                icon: const Icon(Icons.more_vert),
                itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
                  PopupMenuItem(
                    onTap: () {
                      context.read<LibraryBloc>().add(ToggleEditModeEvent());
                    },
                    child: Row(
                      spacing: 10,
                      children: [Icon(Icons.edit_document), Text('edit mode')],
                    ),
                  ),
                  PopupMenuItem(
                    onTap: () {},
                    child: Row(
                      spacing: 10,
                      children: [
                        Icon(Icons.bookmark_add),
                        Text('add all vocabs to review'),
                      ],
                    ),
                  ),
                  PopupMenuItem(
                    onTap: () {},
                    child: Row(
                      spacing: 10,
                      children: [Icon(Icons.rectangle), Text('Flash Cards')],
                    ),
                  ),
                ],
              ),
            ],
            centerTitle: true,
            collapsedHeight: 60,
            expandedHeight: 100,
            floating: true,
            pinned: true,
            snap: true,

            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                margin: EdgeInsets.only(bottom: 5),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: BlocBuilder<LibraryBloc, LibraryState>(
                        builder: (context, state) {
                          if (state is VocabReadyState) {
                            return Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                              ),
                              child: Row(
                                spacing: 10,
                                children:
                                    [
                                      ChoiceChip(
                                        selected: state.type == 'all',
                                        label: Text("all"),
                                        onSelected: (value) {
                                          context.read<LibraryBloc>().add(
                                            FliterVocabEvent(filter: "all"),
                                          );
                                        },
                                      ),
                                    ] +
                                    VocabType.values
                                        .map(
                                          (e) => ChoiceChip(
                                            onSelected: (value) {
                                              context.read<LibraryBloc>().add(
                                                FliterVocabEvent(
                                                  filter: e.name,
                                                ),
                                              );
                                            },
                                            selected: state.type == e.name,
                                            label: Text(e.name),
                                          ),
                                        )
                                        .toList(),
                              ),
                            );
                          }
                          return skeletonSpace();
                        },
                      ),
                    ),
                  ],
                ),
              ),
              // background: Container(color: Colors.amber),
            ),
          ),
          BlocBuilder(
            bloc: context.read<LibraryBloc>(),
            builder: (context, state) {
              if (state is VocabReadyState) {
                return _buildVocabReady(state.viewVocabs, state.isEditMode);
              } else if (state is LoadingVocab) {
                return SliverToBoxAdapter(
                  child: SizedBox(
                    height: MediaQuery.of(context).size.height,
                    child: skeletonListView(),
                  ),
                );
              }
              return SliverToBoxAdapter(child: SizedBox());
            },
          ),
        ],
      ),
    );
  }

  Widget _buildVocabReady(List<VocabEntity> vocabs, bool isEditMode) {
    return SliverList(
      delegate: SliverChildBuilderDelegate((context, index) {
        final vocab = vocabs[index];
        return ListTile(
          onTap: () {},
          leading: Text("#${index + 1}"),
          title: Text(vocab.kana),
          subtitle: Text(vocab.meaning),

          trailing: isEditMode
              ? IconButton(
                  onPressed: () {
                    Navigator.pushNamed(
                      context,
                      RoutesName.vocabUpdate,
                      arguments: [vocabs, index, context.read<LibraryBloc>()],
                    );
                  },
                  icon: Icon(Icons.edit),
                )
              : IconButton(
                  color: vocab.isInReview ? Colors.green : null,
                  onPressed: () {
                    if (vocab.isInReview) {
                      context.read<LibraryBloc>().add(
                        RemoveFromReviewEvent(entity: vocab),
                      );
                    } else {
                      context.read<LibraryBloc>().add(
                        AddToReviewEvent(entity: vocab),
                      );
                    }
                  },
                  icon: Icon(
                    vocab.isInReview
                        ? Icons.bookmark_added
                        : Icons.bookmark_add,
                  ),
                ),
          // isThreeLine: true,
        );
      }, childCount: vocabs.length),
    );
  }
}

Widget skeletonSpace() {
  return Skeletonizer(
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Row(
        spacing: 10,
        children: VocabType.values
            .map((e) => ChoiceChip(selected: false, label: Text(e.name)))
            .toList(),
      ),
    ),
  );
}
