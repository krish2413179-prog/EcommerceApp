import 'package:ecommerce2/screens/login_page.dart';
import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
class Popupscreen extends StatefulWidget {
  const Popupscreen({super.key});

  @override
  State<Popupscreen> createState() => _PopupscreenState();
}



class _PopupscreenState extends State<Popupscreen> {
  int activeIndex = 0;
  List<String> images = [
    'assets/images/1.png',
    'assets/images/2.png',
    'assets/images/3.png',
    'assets/images/4.png',
    'assets/images/5.png',
    'assets/images/6.png',
    'assets/images/7.png',
    'assets/images/8.png',
    'assets/images/9.png',
    'assets/images/10.png',

  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:Stack(
        children: [
          Container(
            decoration: BoxDecoration(
          color: Colors.yellow,
              ),
            child: SafeArea(
                child: Padding(
                    padding: EdgeInsets.only(bottom: 40.0,left: 40.0, right: 40.0,top: 150),
                    child: Align(
                      alignment: Alignment.bottomRight,
                      child: ElevatedButton.icon(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => const LoginPage()),
                          );
                        },
                        icon: const Icon(Icons.arrow_forward, size: 24.0,color: Colors.white,),
                        label: Text(
                          "Get Started",
                          style: TextStyle(
                            fontSize: 20.0,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          )
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.black,
                        )
                      ),
                          )

                    ),
            ),


          ),
          Padding(padding: EdgeInsets.only(top: 50.0,left: 20),
          child: Align(
            alignment: Alignment.topLeft,
            child: Icon(
            FontAwesomeIcons.arrowLeft
            ),
          ),),
          Padding(padding: EdgeInsets.only(bottom: 150.0,left: 40,right: 60),
          child: Align(
            alignment: Alignment.bottomLeft,
            child: Text(
                "Experience true value,\n Don't just shop,\n save smarter today."
                ,
              textAlign: TextAlign.left,
              style: TextStyle(
                fontSize: 46.0,
                fontWeight: FontWeight.bold,
                fontFamily: 'Crazy'

              )

            ),
          ),
          ),
          Padding(padding: EdgeInsets.only(top: 20),
          child :Column(
              children: [
                CarouselSlider.builder(itemCount: images.length, itemBuilder: (context, index, realIndex) {
                  final imageUrl = images[index];
                  return buildImage(imageUrl, index);

                }, options: CarouselOptions(height: 400,
                    autoPlay: true,
                    autoPlayInterval: Duration(seconds: 3))

                ),
                SizedBox(height: 12),
                buildIndicator(),
              ],
          )
          )

        ],
      )

    );

  }
  Widget buildIndicator() => AnimatedSmoothIndicator(
    activeIndex: activeIndex,
    count: images.length,
    effect: const ExpandingDotsEffect(
      dotWidth: 15,
      activeDotColor: Colors.blue,
    ),
  );
}


Widget buildImage(String urlImage, int index) => Container(
margin: EdgeInsets.symmetric(horizontal: 5),
child: Image.asset(
  urlImage,
  fit: BoxFit.cover,
),);
