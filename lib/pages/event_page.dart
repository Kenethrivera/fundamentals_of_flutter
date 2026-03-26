import 'package:flutter/material.dart';

class EventPage extends StatelessWidget{
  const EventPage ({super.key});

  @override
  Widget build (BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Events', style: TextStyle(fontSize: 24,fontWeight: FontWeight.w500)),
        foregroundColor: Colors.black,
        backgroundColor: const Color.fromARGB(255, 119, 181, 231),
        actions: [
          Padding(padding: const EdgeInsets.only(right: 12),
          child: Row(
            children: [

              TextButton.icon(
                  onPressed: () {
                    Navigator.pushNamed(context, "/home");
                  },
                  icon: const Icon(Icons.home_outlined, color: Colors.black, size: 20),
                  label: const Text(
                    'Home',
                    style: TextStyle(color: Colors.black, fontSize: 18),
                  ),
                ),

                const SizedBox(width: 6,),

                TextButton.icon(
                  onPressed: () {
                    Navigator.pushNamed(context, '/ministries');
                  },
                  icon: const Icon(Icons.groups_outlined, color: Colors.black, size: 20),
                  label: const Text(
                    'Ministries',
                    style: TextStyle(color: Colors.black, fontSize: 18),
                  ),
                ),

                const SizedBox(width: 6),

                TextButton.icon(
                  onPressed: () {
                    Navigator.pushNamed(context, '/gallery');
                  },
                  icon: const Icon(Icons.photo_outlined, color: Colors.black, size: 20,),
                  label: const Text(
                    'Gallery',
                    style: TextStyle(color: Colors.black, fontSize: 18),
                  ),
                ),

                const SizedBox(width: 6),

                TextButton.icon(
                  onPressed: () {
                    Navigator.pushNamed(context, '/profile');
                  },
                  icon: const Icon(Icons.person_outlined, color: Colors.black, size: 20),
                  label: const Text(
                    'About Us',
                    style: TextStyle(color: Colors.black, fontSize: 18),
                  ),
                ),
              
            ],
          ),
          
          )

        ],
      ),

       // bodyy

      body: SingleChildScrollView(
        child: Padding(padding: const EdgeInsets.all(30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children:  [
            const Text('Upcoming Events',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)
            ),

            const SizedBox(height: 16),

            LayoutBuilder(builder: (context, constraints) {
              double cardWidth = (constraints.maxWidth - 16) / 2;

              return Wrap(
                spacing: 16,
                runSpacing: 16,
                children: [
                  SizedBox(
                    width: cardWidth,
                    child: cardBuilder('February', '14', 'Youth Heart\'s Day Fellowship', '4:00 - 7:00 PM @ ACC'),
                  ),
                  SizedBox(
                    width: cardWidth,
                    child: cardBuilder('March', '21', 'Youth Fellowship', '4:00 - 7:00 PM @ ACC'),
                  ),
                  SizedBox(
                    width: cardWidth,
                    child: cardBuilder('March', '21', 'Couples Fellowship', '4:00 - 7:00 PM @ ACC'),
                  ),
                  SizedBox(
                    width: cardWidth,
                    child: cardBuilder('March', '22', 'Fire Drill Fellowship', '1: 00 PM onwards @ Binan CDRRMO'),
                  ),
                  SizedBox(
                    width: cardWidth,
                    child: cardBuilder('March', '29', 'Couple\'s Night', '7:00 - 9:00 PM @ ACC'),
                  ),
                  SizedBox(
                    width: cardWidth,
                    child: cardBuilder('April', '5', 'Easter Sunrise Worship', '04:00 - 7:00 AM @ ACC'),
                  ),
                  SizedBox(
                    width: cardWidth,
                    child: cardBuilder('April', '12', 'Sports Fests', '@ Adelina Phase 3 Court'),
                  ),
                  SizedBox(
                    width: cardWidth,
                    child: cardBuilder('April', '19', 'Quarterly Meeting', 'After Worship Service @ ACC'),
                  ),
                ],

              );
            }),

          ],
        ),),
      ),
    );
  } // widget end

  Widget cardBuilder (String month, String day, String title, String details) {
    return Padding(padding: const EdgeInsets.only(bottom: 12),

      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),

        child: Padding(padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color:  const Color(0xFFEFF6FF),
                borderRadius: BorderRadius.circular(10),
              ),

              child: Column(
                children: [
                  Text(month, style: const TextStyle(fontSize: 12)),
                  Text(day, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                ],
              ),
            ),

            const SizedBox(width: 16,),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4,),
                  Text(details, style: TextStyle(color: Colors.black54)),
                ],
              ),
            ),

            TextButton(onPressed: () {

            }, child: const Text('View')),

          ],
        ),
        ),

      ), 
    );
  }
}