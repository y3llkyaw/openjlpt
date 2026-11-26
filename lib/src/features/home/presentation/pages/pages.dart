import 'package:material_ui/material_ui.dart';
import 'package:openjlpt/src/core/routes/names.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Home Page'), centerTitle: true),
      body: Column(
        children: [
          ListTile(
            title: Text("Library"),
            onTap: () {
              Navigator.pushNamed(context, RoutesName.library);
            },
          ),
        ],
      ),
    );
  }
}
