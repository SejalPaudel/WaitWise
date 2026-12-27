import 'package:material_ui/material_ui.dart';

class AppointmentPage extends StatefulWidget {
  const new({super.key});

  @override
  State<AppointmentPage> createState() => _AppointmentPageState();
}

class _AppointmentPageState extends State<AppointmentPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: Text("Appointment Page")));
  }
}
