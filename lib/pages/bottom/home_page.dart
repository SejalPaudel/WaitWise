import 'package:material_ui/material_ui.dart';
import 'package:wait_wise/widgets/business_card_widget.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    const primaryGreen = Color(0xFF11796F);
    const textColor = Color(0xFF173B46);

    return SafeArea(
      child: SingleChildScrollView(
        padding: const .symmetric(horizontal: 17, vertical: 25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                //greetings text
                const Text(
                  "Good Morning, Sejal!",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: textColor,
                  ),
                ),

                //notification icon
                IconButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('No new notifications')),
                    );
                  },
                  icon: const Icon(Icons.notifications_none, color: textColor),
                ),
              ],
            ),
            const SizedBox(height: 15),

            //search icon and field
            TextField(
              decoration: InputDecoration(
                hintText: "Search",
                hintStyle: const TextStyle(fontSize: 12, color: Colors.grey),
                prefixIcon: const Icon(
                  Icons.search,
                  size: 20,
                  color: Colors.grey,
                ),
                contentPadding: const .symmetric(vertical: 12),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(color: Colors.black54),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(color: Colors.black54),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(color: primaryGreen, width: 1.5),
                ),
              ),
            ),
            const SizedBox(height: 30),

            //apointment section
            Container(
              width: double.infinity,
              padding: const .all(15),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black54),
                borderRadius: BorderRadius.circular(15),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Your appointment today",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: textColor,
                    ),
                  ),
                  SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Haven Hair Studio", style: TextStyle(fontSize: 12)),
                      Text("Haircut", style: TextStyle(fontSize: 12)),
                      Text("2:30 PM", style: TextStyle(fontSize: 12)),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 28),

            const Padding(
              padding: .only(left: 7),
              child: Text(
                "Nearby Businesses",
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: textColor,
                ),
              ),
            ),
            const SizedBox(height: 15),

            //reusable business card
            const BusinessCardWidget(
              name: "Haven Hair Station",
              category: "Hair Salon",
              distance: "1.7 km",
              waitTime: "30 mins",
            ),
            const SizedBox(height: 13),

            const BusinessCardWidget(
              name: "Kora & Co.",
              category: "MakeUp",
              distance: "0.4 km",
              waitTime: "3 mins",
            ),
            const SizedBox(height: 13),

            const BusinessCardWidget(
              name: "Urban Studio",
              category: "Barber",
              distance: "1 km",
              waitTime: "10 mins",
            ),
          ],
        ),
      ),
    );
  }
}
