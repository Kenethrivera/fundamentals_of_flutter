import 'package:flutter/material.dart';

class HomePage extends StatelessWidget{
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Adelina Christian Church'),
        foregroundColor: Colors.black,
        backgroundColor: const Color(0xFF77B5E7),
        
      ),
      drawer: Drawer(

        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(20, 40, 20, 20),
              color: const Color.fromARGB(255, 220, 223, 255),
              child: Text(
                'Adelina Christian Church',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
            ),
            

            const Divider(height: 4),
              //drawer body
            Expanded(
              child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 8),
              children: [
                ListTile( 
                  leading: const Icon(Icons.event),
                  title: const Text('Event'),
                  onTap: () {
                    Navigator.pushNamed(context, '/events');
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.groups),
                  title: const Text('Ministries'),
                  onTap: () {
                    Navigator.pushNamed(context, '/ministries');
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.photo),
                  title: const Text('Gallery'),
                  onTap: () {
                    Navigator.pushNamed(context, '/gallery');
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.person),
                  title: const Text('About Us'),
                  onTap: () {
                    Navigator.pushNamed(context, '/profile');
                  },
                ),
                
              ],
            ),
          ),
        ],
      ),
      ),
        
      
      



      //body
      
      body: SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 70, vertical: 40),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: const [
                SizedBox(width: 6),
                Text(
                    'Welcome to Adelina Christian Church',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
              ]
              
            ),

            const SizedBox(height: 8),

            const Text(
              'Growth in Faith. Servce with Love. Connect with the community.',
                style: TextStyle(fontSize: 14),
            ),

            const SizedBox(height: 30),

            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pushNamed(context, '/events');
                  }, 
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 25),
                    textStyle: const TextStyle(fontSize: 16)
                  ),
                  icon: const Icon(Icons.event),
                  label: const Text('View Events'),
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pushNamed(context, '/ministries');
                  }, 
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 25),
                    textStyle: const TextStyle(fontSize: 16),
                  ),
                  icon: const Icon(Icons.groups),
                  label: const Text('View Ministries'),
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pushNamed(context, '/profile');
                  }, 
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 25),
                    textStyle: const TextStyle(fontSize: 16),
                  ),
                  icon: const Icon(Icons.person),
                  label: const Text('About Us'),
                  ),
                )
              ],
            ),

            const SizedBox(height: 30),

            const Text('Activity Summary',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),

            const SizedBox(height: 10),

            Row(
              children: [
                Expanded(
                  child: SizedBox(height: 130,
                  child: Card(
                    color: const Color.fromARGB(255, 217, 234, 255),
                    elevation: 4,
                    child: Padding(padding: const EdgeInsets.all(16),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Text('5',
                        style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                        ),
                        SizedBox(height: 6),
                        Text('Ministries'),
                      ],
                    ),
                    ),
                  ),
                  )
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: SizedBox(height: 130,
                  child: Card(
                    color: const Color.fromARGB(255, 255, 237, 214),
                    elevation: 4,
                    child: Padding(padding: const EdgeInsets.all(16),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Text('6',
                        style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
                        SizedBox(height: 6),
                        Text('Upcoming Events'),
                      ],
                    )),
                  )
                  )
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: SizedBox(height: 130,
                  child: Card(
                    color: const Color.fromARGB(255, 199, 221, 206),
                    elevation: 4,
                    child: Padding(padding: const EdgeInsets.all(16),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Text('60',
                        style: TextStyle(fontSize:26, fontWeight: FontWeight.bold)),
                        SizedBox(height: 6),
                        Text('Members')
                      ],
                    )),
                  ),
                  
                  )
                )

              ],
            ),

            const SizedBox(height: 30),

            const Text('Verses for you!',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),

            const SizedBox(height: 10),

            Row(
              children: [
                Expanded(
                  child: SizedBox(height: 200,
                  child: Card(
                    color: const Color(0xFFF8FAFC),
                    elevation: 10,
                    child: Padding(padding: const EdgeInsetsGeometry.all(16),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Text('Do not be anxious about anything, but in everything, by prayer and petition, with thanksgiving, present your requests to God.',
                        style: TextStyle(fontSize: 14, fontWeight: FontWeight.w300),
                        textAlign: TextAlign.center),
                        SizedBox(height: 6),
                        Text('Philippians 4: 6', style: TextStyle(fontWeight: FontWeight.bold))
                      ],
                    ),
                    ),
                  )
                  )
                ),
                const SizedBox(width: 12,),

                Expanded(child: SizedBox(height: 200,
                child: Card(
                  color: const Color(0xFFF8FAFC),
                  elevation: 10,
                  child: Padding(padding: const EdgeInsetsGeometry.all(16),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Text('Therefore go and make disciples of all nations, baptizing them in the name of the Father and of the Son and of the Holy Spirit.',
                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.w300,),
                      textAlign: TextAlign.center,),
                      SizedBox(height: 6),
                      Text('Matthew 28:19', style: TextStyle(fontWeight: FontWeight.bold))
                    ],
                  ),
                  ),
                ),
                )
                ),

                const SizedBox(width: 12),

                Expanded(child: SizedBox(height: 200,
                child: Card(
                  color: const Color(0xFFF8FAFC),
                  elevation: 10,
                  child: Padding(padding: const EdgeInsetsGeometry.all(16),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Text('In all your ways acknowledge him, and he will make your paths straight.',
                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.w300),
                      textAlign: TextAlign.center),
                      SizedBox(height: 6),
                      Text('Proverbs3:6', style: TextStyle(fontWeight: FontWeight.bold)),
                    ],
                  ),),

                ),
                ),
                ),

              ],
            )


          ],
        ), 
      ),



    ),
    );
  }
}

// NOTO:

// NAVBAR CODE FOR USING THE HAMBURGER THING
// CONTAINS TEXT TILE

// drawer: Drawer(
      //   child: ListView(
      //     children: [
      //       const DrawerHeader(
      //         decoration: BoxDecoration(color: Colors.blue),
      //         child: Text('Church Menu'),
      //       ),
      //       ListTile(
      //         title: const Text('Profile'),
      //         onTap: () {
      //           Navigator.pushNamed(context, '/profile');
      //         },
      //       ),
      //       ListTile(
      //         title: Text('Ministries'),
      //         onTap: () {
      //           Navigator.pushNamed(context, '/ministires');
      //         },
      //       ),
      //       ListTile(
      //         title: Text('Events'),
      //         onTap: () {
      //           Navigator.pushNamed(context, '/events');
      //         },
      //       ),
      //     ],
      //   ),
      // ),

