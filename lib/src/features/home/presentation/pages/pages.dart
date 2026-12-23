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
            leading: Icon(Icons.book),
            title: Text("Library"),
            onTap: () {
              Navigator.pushNamed(context, RoutesName.library);
            },
          ),
          ListTile(
            leading: Icon(Icons.reviews),
            title: Text("Reviews"),
            onTap: () {
              Navigator.pushNamed(context, RoutesName.review);
            },
          ),
          ListTile(
            leading: Icon(Icons.settings),
            title: Text("Settings"),
            onTap: () {
              Navigator.pushNamed(context, RoutesName.setting);
            },
          ),
        ],
      ),
    );
  }
}
