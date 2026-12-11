import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:openjlpt/src/core/routes/routes.dart';
import 'package:openjlpt/src/core/utils/utils.dart';
import 'package:openjlpt/src/features/library/domain/entities/entities.dart';
import 'package:openjlpt/src/features/library/presentation/bloc/library_bloc.dart';
import 'package:openjlpt/src/features/library/presentation/bloc/updateVocabbloc/update_vocab_bloc.dart';

part 'vocab_update.dart';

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
      appBar: AppBar(title: Text("Lesson $lessonNumber"), centerTitle: true),
      body: BlocBuilder(
        bloc: context.read<LibraryBloc>(),
        builder: (context, state) {
          if (state is VocabReadyState) {
            return _buildVocabReady(state.vocabs);
          }
          return Column();
        },
      ),
    );
  }

  Widget _buildVocabReady(List<VocabEntity> vocabs) {
    return ListView.builder(
      itemCount: vocabs.length,
      itemBuilder: (context, index) {
        final vocab = vocabs[index];
        return ListTile(
          onTap: () {
            Navigator.pushNamed(
              context,
              RoutesName.vocabUpdate,
              arguments: [vocabs, index, context.read<LibraryBloc>()],
            );
          },
          title: Text(vocab.kana),
          subtitle: Text(vocab.meaning),
          // isThreeLine: true,
        );
      },
    );
  }
}
