import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:openjlpt/src/features/review/presentation/bloc/review_bloc.dart';

class ReviewPage extends StatelessWidget {
  const ReviewPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Review Page'), centerTitle: true),
      body: BlocBuilder<ReviewBloc, ReviewState>(
        builder: (context, state) {
          if (state is ReviewReady) {
            log(state.runtimeType.toString());
            final current = state;
            return ListView.builder(
              itemCount: current.vocabs.length,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: Text("#${1 + index}"),
                  title: Text(current.vocabs[index].kana),
                  subtitle: Text(current.vocabs[index].kana),
                );
              },
            );
          }
          return SizedBox();
        },
      ),
    );
  }
}
