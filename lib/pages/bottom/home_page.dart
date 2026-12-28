import 'package:material_ui/material_ui.dart';

class HomePage extends StatefulWidget {
  const new({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          //first row: greeting
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Good Morning, Sejal!",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.secondary,
                ),
              ),

              IconButton(
                  onPressed: (){
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                          content: Text("No new notification")
                      ),
                    );
                  },
                  icon:  Icon(
                    Icons.notifications_none,
                    color: Theme.of(context).colorScheme.secondary,
                  ),
              ),
            ],
          ),

          const SizedBox(height: 15),

          //Search bar
          TextField(
            decoration: InputDecoration(
              hintText: "Search Today",
              hintStyle: const TextStyle(
                fontSize: 12,
                color: Colors.grey,
              ),
              prefixIcon: const Icon(
                Icons.search,
                size: 20,
                color: Colors.grey,
              ),
              contentPadding: const .symmetric(
                vertical: 12,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: const BorderSide(
                  color: Colors.black26
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: const BorderSide(
                  color: Colors.black26
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide:  BorderSide(
                  color: Theme.of(context).colorScheme.primary,
                  width: 1.5
                ),
              ),
            ),
          ),

          const SizedBox(height: 30),

          //Contents
          Container(
            width: double.infinity,
            padding: const .all(15),
            decoration: BoxDecoration(
              border: Border.all(
                color: Colors.black,
              ),
              borderRadius: BorderRadius.circular(15)
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Your appointment today",
                ),

                SizedBox(height: 12),


              ],
            ),
          )
        ],
      ),
    );
  }
}
