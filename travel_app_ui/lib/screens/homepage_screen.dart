import 'dart:math';

import 'package:flutter/material.dart';
import 'package:travel_app_ui/screens/destination_screen.dart';
import 'package:travel_app_ui/screens/places.dart';

class HomepageScreen extends StatefulWidget {
  const HomepageScreen({super.key});

  @override
  State<HomepageScreen> createState() => _HomepageScreenState();
}

class _HomepageScreenState extends State<HomepageScreen> {
  final List<String> categories = const [
    'Most Viewed',
    'Latest',
    'popular',
    'destinations',
    'all',
  ];

  List<Places> placeArr = [
    Places(
      'https://duqjpivknq39s.cloudfront.net/2019/02/800x750-1.jpg',
      'Ruwanwalisaya',
      'Anurashapura',
      'Anuradhapura, Sri Lanka',
      '4.8',
      'Experience the peaceful evening पूजा (vandana) at Ruwanwalisaya, where hundreds of devotees gather with flowers and oil lamps. Walk around the stupa (pradakshina) while chanting or observing rituals. The illuminated white stupa under the night sky creates a deeply spiritual and calming atmosphere.',
      '30°C',
      'Free',
    ),
    Places(
      'https://duqjpivknq39s.cloudfront.net/2018/12/sigiriya-800x750.jpg',
      'Sigiriya',
      'Matale',
      'Matale, Sri Lanka',
      '4.7',
      'Climb the iconic Sigiriya Rock Fortress via ancient stairways, passing frescoes and the famous Lion’s Paw entrance. The final reward is a breathtaking 360° view from the top, where the ruins of King Kashyapa’s palace remain. Best done early morning to avoid heat and crowds.',
      '28°C',
      '\$30',
    ),
    Places(
      'https://duqjpivknq39s.cloudfront.net/2019/01/800x750-9.jpg',
      'Dambulla Cave Temple',
      'Matale',
      'Matale, Sri Lanka',
      '4.6',
      'Walk through five ancient caves filled with over 150 Buddha statues and detailed murals covering walls and ceilings. Each cave tells a story of Sri Lankan Buddhist history. The calm interior atmosphere contrasts beautifully with the climb up to the temple.',
      '29°C',
      '\$10',
    ),
    Places(
      'https://hamoos.com/wp-content/uploads/2017/01/Adams-Peak.png',
      'Adam\'s Peak',
      'Ratnapura',
      'Ratnapura, Sri Lanka',
      '4.5',
      'Start the climb at night with thousands of pilgrims and reach the summit before sunrise. Witness the magical sunrise and the triangular shadow cast by the mountain. The journey is both physically demanding and spiritually meaningful.',
      '22°C',
      'Free',
    ),
    Places(
      'https://media-cdn.tripadvisor.com/media/photo-s/16/1f/bc/90/yala-national-park.jpg',
      'Yala National Park',
      'Hambantota',
      'Hambantota, Sri Lanka',
      '4.4',
      'Go on an early morning or evening jeep safari to spot leopards, elephants, crocodiles, and exotic birds. Yala has one of the highest leopard densities in the world, making it a top wildlife destination. The rugged terrain adds adventure to the experience.',
      '32°C',
      '\$50',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Column(
              children: [
                Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Hi Shela 👋',
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        Text(
                          'Explore the world with us',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w300,
                            color: Colors.grey.shade800,
                          ),
                        ),
                      ],
                    ),
                    Spacer(),
                    CircleAvatar(
                      radius: 25,
                      backgroundImage: NetworkImage(
                        'https://images.unsplash.com/photo-1508214751196-bcfd4ca60f91?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8cHJvZmlsZXxlbnwwfHwwfHx8MA%3D%3D&auto=format&fit=crop&w=500&q=60',
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20),
                Container(
                  padding: EdgeInsets.only(left: 10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                    border: Border.all(color: Colors.grey.shade600),
                  ),
                  child: Row(
                    children: [
                      SizedBox(
                        width: (size.width - 20) * 0.8,
                        child: TextField(
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            hintText: 'Search for destination',
                          ),
                        ),
                      ),
                      Container(
                        width: 1,
                        height: 35,
                        color: Colors.grey.shade600,
                      ),
                      Spacer(),
                      Icon(
                        Icons.filter_list_rounded,
                        color: Colors.grey.shade600,
                      ),
                      Padding(padding: EdgeInsets.only(left: 10, right: 10)),
                    ],
                  ),
                ),
                SizedBox(height: 30),
                Row(
                  children: [
                    Text(
                      'Popular Destination',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Spacer(),
                    Text(
                      'See All',
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20),

                SizedBox(
                  height: 60,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: categories.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                          decoration: BoxDecoration(
                            color: index == 0
                                ? Colors.grey.shade800
                                : Colors.grey.shade200,
                            borderRadius: BorderRadius.all(Radius.circular(10)),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: Text(
                              categories[index],
                              style: TextStyle(
                                color: index == 0 ? Colors.white : Colors.black,
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),

                SizedBox(height: 20),
                SizedBox(
                  height: ((size.width - 20) * 0.6) * 1.4,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: placeArr.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    DestinationScreen(place: placeArr[index]),
                              ),
                            );
                          },
                          child: Container(
                            margin: const EdgeInsets.only(bottom: 16),
                            width: (size.width - 20) * 0.6,
                            decoration: BoxDecoration(
                              color: Colors.grey.shade300,
                              borderRadius: BorderRadius.circular(25),
                              image: DecorationImage(
                                image: NetworkImage(placeArr[index].image),
                                fit: BoxFit.cover,
                              ),
                            ),
                            child: Stack(
                              children: [
                                Positioned(
                                  top: 12,
                                  right: 12,
                                  child: CircleAvatar(
                                    backgroundColor: Colors.black.withOpacity(
                                      0.5,
                                    ),
                                    child: const Icon(
                                      Icons.favorite_border_rounded,
                                      color: Colors.white,
                                      size: 30,
                                    ),
                                  ),
                                ),
                                Align(
                                  alignment: Alignment.bottomCenter,
                                  child: Padding(
                                    padding: const EdgeInsets.only(bottom: 12),
                                    child: Container(
                                      width: size.width * 0.5,
                                      height: (size.width * 0.5) * 0.3,
                                      decoration: BoxDecoration(
                                        color: Colors.black.withOpacity(0.5),
                                        borderRadius: BorderRadius.circular(15),
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Column(
                                          children: [
                                            Row(
                                              children: [
                                                RichText(
                                                  text: TextSpan(
                                                    text: placeArr[index].name,
                                                    style: const TextStyle(
                                                      color: Colors.white,
                                                      fontSize: 13,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                    ),
                                                    children: [
                                                      TextSpan(
                                                        text:
                                                            ' ,${placeArr[index].city}',
                                                        style: const TextStyle(
                                                          color: Colors.white,
                                                          fontSize: 11,
                                                          fontWeight:
                                                              FontWeight.w400,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ),
                                            const SizedBox(height: 11),
                                            Row(
                                              children: [
                                                const Icon(
                                                  Icons.location_on_outlined,
                                                  color: Colors.white,
                                                  size: 11,
                                                ),
                                                const SizedBox(width: 5),
                                                Text(
                                                  placeArr[index].location,
                                                  style: const TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 11,
                                                    fontWeight: FontWeight.w300,
                                                  ),
                                                ),
                                                const Spacer(),
                                                const Icon(
                                                  Icons.star_outline_rounded,
                                                  color: Colors.white,
                                                  size: 11,
                                                ),
                                                const SizedBox(width: 2),
                                                Text(
                                                  placeArr[index].ratings,
                                                  style: const TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 11,
                                                    fontWeight: FontWeight.w300,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Column(
                      children: [
                        Icon(Icons.home_filled, color: Colors.grey.shade800),
                        SizedBox(height: 2),
                        CircleAvatar(
                          radius: 2,
                          backgroundColor: Colors.pinkAccent.shade400,
                        ),
                      ],
                    ),
                    Icon(
                      Icons.watch_later_outlined,
                      color: Colors.grey.shade800,
                    ),
                    Icon(Icons.favorite_outline, color: Colors.grey.shade800),
                    Icon(
                      Icons.supervised_user_circle_outlined,
                      color: Colors.grey.shade800,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
