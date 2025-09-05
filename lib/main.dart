import 'package:flutter/material.dart';
import 'package:jewellery/utils/String_utils.dart';
import 'package:jewellery/widgets/custom_button.dart';
import 'package:jewellery/widgets/custom_card.dart';
import 'package:jewellery/widgets/custom_category.dart';
import 'package:jewellery/widgets/custom_heading.dart';
import 'package:jewellery/widgets/custom_scroll.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    var search = TextEditingController();
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        bottomNavigationBar: BottomNavigationBar(
          items: [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(
              icon: Icon(Icons.shopping_cart),
              label: 'Cart',
            ),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.all(20.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Location',
                          style: TextStyle(
                            fontSize: StringUtils.f_size,
                            color: Colors.brown[600],
                          ),
                        ),
                        const SizedBox(height: 5),
                        Row(
                          children: const [
                            Icon(Icons.location_on, color: Colors.brown),
                            SizedBox(width: 5),
                            Text('Pakistan'),
                          ],
                        ),
                      ],
                    ),
                    CircleAvatar(
                      backgroundColor: Colors.grey[300],
                      child: const Icon(Icons.notifications),
                    ),
                  ],
                ),

                const SizedBox(height: 25),

                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: search,
                        decoration: InputDecoration(
                          prefixIcon: const Icon(Icons.search),
                          hintText: 'Search item by name',
                          labelText: 'Item name:',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 15),
                    CircleAvatar(
                      backgroundColor: Colors.brown,
                      child: const Icon(
                        Icons.view_list_rounded,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 25),

                CustomScroll(
                  headText: 'New Collection',
                  deals: 'Discount 50% for the first transaction',
                  image: 'assets/images/first.png',
                ),
                SizedBox(height: 30),
                CustomHeading(text: 'Category'),
                SizedBox(height: 10),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      CustomCategory(
                        text: 'EARINGS',
                        image: 'assets/images/earings.png',
                      ),
                      CustomCategory(
                        text: 'BRACELET',
                        image: 'assets/images/bracelet.png',
                      ),
                      CustomCategory(
                        text: 'NECKLACE',
                        image: 'assets/images/nacklace.png',
                      ),
                      CustomCategory(
                        text: 'RING',
                        image: 'assets/images/ring.png',
                      ),
                      CustomCategory(
                        text: 'BANGLES',
                        image: 'assets/images/bangles.png',
                      ),
                      CustomCategory(
                        text: 'DEALS',
                        image: 'assets/images/deals.png',
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 30),
                CustomHeading(text: 'Flash Sale'),
                SizedBox(height: 10),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CustomButton(
                        text: 'All',
                        width: 70,
                        color: Colors.white,
                        borderclr: Colors.black,
                        btntextclr: Colors.black,
                        ontap: () {
                          print('All');
                        },
                      ),
                      SizedBox(width: 8),
                      CustomButton(
                        text: 'Newest',
                        width: 70,
                        borderclr: Colors.black,

                        color: Colors.white,
                        btntextclr: Colors.black,

                        ontap: () {
                          print('All');
                        },
                      ),
                      SizedBox(width: 8),

                      CustomButton(
                        text: 'Old',
                        width: 70,

                        color: Colors.white,
                        btntextclr: Colors.black,
                        borderclr: Colors.black,

                        ontap: () {
                          print('All');
                        },
                      ),
                      SizedBox(width: 8),

                      CustomButton(
                        text: 'Trendy',
                        width: 70,
                        borderclr: Colors.black,

                        color: Colors.white,
                        btntextclr: Colors.black,

                        ontap: () {
                          print('All');
                        },
                      ),
                      SizedBox(width: 8),

                      CustomButton(
                        text: 'Modern',
                        width: 70,
                        borderclr: Colors.black,

                        color: Colors.white,
                        btntextclr: Colors.black,

                        ontap: () {
                          print('All');
                        },
                      ),
                      SizedBox(width: 8),

                      CustomButton(
                        text: 'Sale',
                        width: 70,
                        borderclr: Colors.black,

                        color: Colors.white,
                        btntextclr: Colors.black,

                        ontap: () {
                          print('All');
                        },
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 18),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      CustomCard(
                        name: 'Name Earings',
                        price: '700',
                        image: 'assets/images/name.png',
                      ),
                      SizedBox(width: 5),
                      CustomCard(
                        name: 'HandChain bracelet',
                        price: '400',
                        image: 'assets/images/handchain.png',
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 12),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      CustomCard(
                        name: 'Rose Gold Earings',
                        price: '900',
                        image: 'assets/images/rose.png',
                      ),
                      SizedBox(width: 5),

                      CustomCard(
                        name: 'Pearl Bracelet',
                        price: '550',
                        image: 'assets/images/pearl.png',
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 12),

                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      CustomCard(
                        name: 'Pearl Necklace',
                        price: '600',
                        image: 'assets/images/nacklace.png',
                      ),
                      SizedBox(width: 5),

                      CustomCard(
                        name: 'Solitaire Ring',
                        price: '1000',
                        image: 'assets/images/solatire.png',
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 12),

                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      CustomCard(
                        name: 'Couple Bracelet',
                        price: '1200',
                        image: 'assets/images/couple.png',
                      ),
                      SizedBox(width: 5),

                      CustomCard(
                        name: 'FriendShip Band',
                        price: '400',
                        image: 'assets/images/friendship.png',
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
