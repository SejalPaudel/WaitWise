import 'package:material_ui/material_ui.dart';

class ExplorePage extends StatefulWidget {
  const new({super.key});

  @override
  State<ExplorePage> createState() => _ExplorePageState();
}

class _ExplorePageState extends State<ExplorePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Text("Explore Page"),
    );
  }
}