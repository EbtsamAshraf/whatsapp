import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:whatsapp/core/app_color.dart';
import 'package:whatsapp/wedgit/sent_mass.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColor.green,
        leading: IconButton(
          onPressed: () {},
          icon: Icon(Icons.arrow_back_ios, color: AppColor.White),
        ),
        title: Row(
          children: [
            CircleAvatar(
              backgroundImage: AssetImage('assets/images/profile.jpg'),
            ),
            SizedBox(width: 10),
            Text(
              'John Safwat',
              style: TextStyle(
                color: AppColor.White,
                fontWeight: FontWeight.w700,
                fontSize: 17,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: ImageIcon(AssetImage('assets/icon/Phone.png'),color: AppColor.White ,),
          ),
          IconButton(
            onPressed: () {},
            icon: ImageIcon(AssetImage('assets/icon/video.png'),color: AppColor.White ,),
          ),
          IconButton(
            onPressed: () {},
            icon: ImageIcon(AssetImage('assets/icon/More-vertical.png'),color: AppColor.White ,),
          ),
        ],
      ),

      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          color: AppColor.Black,
          image: DecorationImage(
            image: AssetImage('assets/images/background.png'),
            fit: BoxFit.cover,
          ),
        ),

        child: Padding(
          padding: EdgeInsets.only(top: 20, left: 20, right: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: ListView(
                  children: [
                    SentMass(massege: "Hello!"),
                    SentMass(massege: "Hello!", isSender: false),
                    SentMass(
                      massege:
                          'Hey! Have you ever thought about how random moments can sometimes turn into the best memories? It’s like the universe loves to surprise us when we least expect it!',
                    ),
                    SentMass(
                      massege: 'what a Great Content Tp learn Flutter',
                      madia: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.asset('assets/images/route.jpg'),
                      ),
                    ),
                    SentMass(
                      massege: ' what a Great Content Tp learn Flutter',
                      isSender: false,
                    ),
                  ],
                ),
              ),

              SafeArea(
                child: Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        cursorColor: AppColor.green,
                        style: TextStyle(color: AppColor.White),
                        decoration: InputDecoration(
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(39),
                            borderSide: BorderSide(
                              width: 1,
                              color: AppColor.green,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(39),
                            borderSide: BorderSide(
                              width: 1,
                              color: AppColor.green,
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(39),
                            borderSide: BorderSide(
                              width: 1,
                              color: AppColor.green,
                            ),
                          ),
                          disabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(39),
                            borderSide: BorderSide(
                              width: 1,
                              color: AppColor.green,
                            ),
                          ),
                          contentPadding: EdgeInsets.symmetric(vertical: 16),
                          prefixIcon: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 7,
                            ),
                            child: ImageIcon(
                              AssetImage("assets/icon/Camera.png"),
                              color: AppColor.White,
                            ),
                          ),
                          suffixIcon: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 7,
                            ),
                            child: ImageIcon(
                              AssetImage("assets/icon/Send.png"),
                              color: AppColor.White,
                            ),
                          ),
                          hintText: 'Type a Message ...',
                          hintStyle: TextStyle(color: AppColor.White),
                        ),
                      ),
                    ),
                    SizedBox(width: 10),
                    Container(
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: AppColor.green,
                        shape: BoxShape.circle,
                      ),
                      child: ImageIcon(
                        AssetImage('assets/icon/Mic.png'),
                        color: AppColor.White,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
