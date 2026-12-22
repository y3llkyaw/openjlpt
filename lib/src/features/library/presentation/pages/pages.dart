import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:openjlpt/src/core/routes/routes.dart';
import 'package:openjlpt/src/core/utils/utils.dart';
import 'package:openjlpt/src/features/library/domain/entities/entities.dart';
import 'package:openjlpt/src/features/library/presentation/bloc/library_bloc.dart';
import 'package:openjlpt/src/features/library/presentation/bloc/updateVocabbloc/update_vocab_bloc.dart';
import 'package:openjlpt/src/features/library/presentation/widgets/widgets.dart';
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
        return Column(
          children: [
            ListTile(
              onTap: () {
                Navigator.pushNamed(
                  context,
                  RoutesName.vocabs,
                  arguments: chapter[index],
                );
              },
              title: Text('Lesson ${chapter[index]} '),
            ),
          ],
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
            title: Text("Lesson $lessonNumber"),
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
                              padding: const EdgeInsets.symmetric(horizontal: 10),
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
                                                FliterVocabEvent(filter: e.name),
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
                          return SizedBox();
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
                return _buildVocabReady(state.viewVocabs);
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

  Widget _buildVocabReady(List<VocabEntity> vocabs) {
    return SliverList(
      delegate: SliverChildBuilderDelegate((context, index) {
        final vocab = vocabs[index];
        return ListTile(
          onTap: () {
            Navigator.pushNamed(
              context,
              RoutesName.vocabUpdate,
              arguments: [vocabs, index, context.read<LibraryBloc>()],
            );
          },
          leading: Text("#${index + 1}"),
          title: Text(vocab.kana),
          subtitle: Text(vocab.meaning),
          trailing: IconButton(onPressed: () {}, icon: Icon(Icons.edit)),
          // isThreeLine: true,
        );
      }, childCount: vocabs.length),
    );
  }
}
