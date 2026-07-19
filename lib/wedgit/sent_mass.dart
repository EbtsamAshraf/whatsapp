import 'package:flutter/material.dart';

import '../core/app_color.dart';

class SentMass extends StatelessWidget {
  final bool isSender;
  final String massege;
  final Widget ? madia;
  const SentMass({super.key, this.isSender = true, required this.massege, this.madia});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: isSender
          ? MainAxisAlignment.start
          : MainAxisAlignment.end,
      children: [
        Container(
          padding: EdgeInsets.all(16),
          margin: EdgeInsets.only(bottom: 16),
          constraints: BoxConstraints(maxWidth: 268),
          decoration: BoxDecoration(
            color: isSender ? AppColor.green : AppColor.messageReceColor,
            borderRadius: BorderRadius.only(
              topRight: isSender ? Radius.circular(16) : Radius.zero,
              topLeft: isSender ? Radius.zero : Radius.circular(16),
              bottomLeft: Radius.circular(16),
              bottomRight: Radius.circular(16),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                massege,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
              if(madia!=null)...[
                SizedBox(height: 7,),
                madia!
              ]
            ],
          ),
        ),
      ],
    );
  }
}
