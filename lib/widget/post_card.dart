import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lagan_mobprog/constant.dart';
import 'package:lagan_mobprog/widget/custom_text.dart';
import 'package:material_ui/material_ui.dart';

import '../screens/detail_screen.dart';

// ignore: must_be_immutable
class PostCard extends StatefulWidget {
  final String userName;
  final String postContent;
  final String date;
  int? numOfLikes;
  final String? postImage;
  final String? avatarImage;

  final Icon icon;
  final bool atProfiles;
  final String imageUrl;

  PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.numOfLikes,
    this.postImage,
    this.avatarImage,
    this.icon = const Icon(Icons.person),
    this.atProfiles = false,
    this.imageUrl = '',
  });

  @override
  State<PostCard> createState() => _PostCardState();
}

int calculateLikes(int? numOfLikes) {
  if (numOfLikes == null) {
    return 0;
  } else if (numOfLikes < 0) {
    return 0;
  } else {
    return numOfLikes;
  }
}

class _PostCardState extends State<PostCard> {
  @override
  Widget build(BuildContext context) {
    final screenUtilSp = ScreenUtil().setSp(10);
    final screenUtilWidth = ScreenUtil().setWidth(10);
    final screenUtilIconSize = ScreenUtil().setSp(15);

    return InkWell(
      onTap: () {
        (widget.atProfiles)
            // ignore: avoid_print
            ? print('Navigating to profile of ${widget.userName}')
            : Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetailScreen(
                    userName: widget.userName,
                    postContent: widget.postContent,
                    date: widget.date,
                    numOfLikes: widget.numOfLikes ?? 0,
                    imageUrl: widget.postImage ?? '',
                    profileImageUrl: widget.avatarImage ?? '',
                  ),
                ),
              );
      },
      child: Card(
        margin: EdgeInsets.all(screenUtilSp),
        child: Padding(
          padding: EdgeInsets.all(screenUtilSp),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: screenUtilSp,
                    backgroundImage: widget.avatarImage != null
                        ? (widget.avatarImage!.startsWith('http')
                                  ? NetworkImage(widget.avatarImage!)
                                  : AssetImage(widget.avatarImage!))
                              as ImageProvider
                        : null,
                    child: widget.avatarImage == null
                        ? Icon(Icons.person)
                        : null,
                  ),
                  SizedBox(width: screenUtilWidth),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: widget.userName,
                        fontSize: ScreenUtil().setSp(14),
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          CustomText(
                            text: widget.date,
                            fontSize: ScreenUtil().setSp(12),
                            color: Colors.grey,
                          ),
                          SizedBox(width: ScreenUtil().setWidth(3)),
                          Icon(
                            Icons.public_rounded,
                            color: Colors.blueGrey,
                            size: screenUtilIconSize,
                          ),
                        ],
                      ),
                    ],
                  ),
                  Spacer(),
                  Icon(Icons.expand_more_sharp),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(5)),
              // post Content
              CustomText(
                text: widget.postContent,
                fontSize: ScreenUtil().setSp(12),
                color: Colors.black,
              ),
              SizedBox(height: ScreenUtil().setHeight(5)),
              widget.postImage != null
                  ? widget.postImage!.startsWith('http')
                        ? Image.network(widget.postImage!)
                        : Image.asset(widget.postImage!)
                  : const SizedBox.shrink(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton.icon(
                    onPressed: () {
                      setState(() {
                        widget.numOfLikes =
                            calculateLikes(widget.numOfLikes) + 1;
                      });
                    },
                    icon: Icon(Icons.thumb_up_rounded, color: fbPrimary),
                    label: CustomText(
                      text: widget.numOfLikes.toString(),
                      fontSize: ScreenUtil().setSp(12),
                      color: fbDarkPrimary,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () {
                      // print('Comment button pressed');
                    },
                    icon: Icon(Icons.comment, color: fbDarkPrimary),
                    label: CustomText(
                      text: 'Comment',
                      fontSize: ScreenUtil().setSp(12),
                      color: fbDarkPrimary,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () {},
                    icon: Icon(Icons.share_sharp, color: fbDarkPrimary),
                    label: CustomText(
                      text: 'Share',
                      fontSize: ScreenUtil().setSp(12),
                      color: fbDarkPrimary,
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Icon(Icons.person),
                  SizedBox(width: ScreenUtil().setWidth(10)),
                  Container(
                    padding: EdgeInsets.fromLTRB(
                      ScreenUtil().setWidth(10),
                      0,
                      0,
                      0,
                    ),
                    alignment: Alignment.centerLeft,
                    height: ScreenUtil().setHeight(25),
                    width: ScreenUtil().setWidth(330),
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.all(
                        Radius.circular(ScreenUtil().setSp(10)),
                      ),
                    ),
                    child: CustomText(
                      text: 'Write a comment...',
                      fontSize: ScreenUtil().setSp(11),
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(10)),
              CustomText(
                text: 'View all comments',
                fontSize: ScreenUtil().setSp(12),
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
