library widgets;

import 'package:material_ui/material_ui.dart';
import 'package:skeletonizer/skeletonizer.dart';

Widget skeletonListView() {
  return Skeletonizer(
    child: ListView.builder(
      itemCount: 10,
      itemBuilder: (context, index) => ListTile(
        title: Text('Item number $index as title'),
        subtitle: const Text('Subtitle here'),
        trailing: const Icon(Icons.ac_unit),
      ),
    ),
  );
}

Widget skeletonChipsView(){
  return Skeletonizer(child: Row(children: [],));
}
