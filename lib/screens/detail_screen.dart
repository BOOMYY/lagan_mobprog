import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lagan_mobprog/constant.dart';
import 'package:material_ui/material_ui.dart';

import '../widget/custom_text.dart';

// ignore: must_be_immutable
class DetailScreen extends StatefulWidget {
  DetailScreen({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.numOfLikes,
    required this.imageUrl,
    required this.profileImageUrl,
  });

  final String userName;
  final String postContent;
  final String date;
  int? numOfLikes;
  final String imageUrl;
  final String profileImageUrl;

  @override
  State<DetailScreen> createState() => _DetailScreenState();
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

class _DetailScreenState extends State<DetailScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text(widget.userName)),
      body: Container(
        color: Colors.white,
        height: ScreenUtil().screenHeight,
        child: SingleChildScrollView(
          child: Column(
            children: [
              (widget.imageUrl.isEmpty)
                  ? SizedBox(height: ScreenUtil().setHeight(0))
                  : Image.network(widget.imageUrl),
              SizedBox(height: ScreenUtil().setHeight(20)),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    (widget.profileImageUrl.isEmpty)
                        ? const Icon(Icons.person)
                        : CircleAvatar(
                            radius: ScreenUtil().setWidth(20),
                            backgroundImage: NetworkImage(
                              widget.profileImageUrl,
                            ),
                          ),
                    SizedBox(width: ScreenUtil().setWidth(10)),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          text: widget.userName,
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            CustomText(
                              text: widget.date,
                              fontSize: ScreenUtil().setSp(15),
                              color: Colors.grey,
                            ),
                            SizedBox(width: ScreenUtil().setWidth(3)),
                            Icon(
                              Icons.public,
                              color: Colors.grey,
                              size: ScreenUtil().setSp(18),
                            ),
                          ],
                        ),
                      ],
                    ),
                    Spacer(),
                    Icon(Icons.more_horiz, color: Colors.grey),
                  ],
                ),
              ),
              SizedBox(height: ScreenUtil().setHeight(15)),
              Divider(),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    TextButton.icon(
                      onPressed: () {
                        setState(() {
                          widget.numOfLikes =
                              calculateLikes(widget.numOfLikes) + 1;
                        });
                      },
                      icon: Icon(
                        Icons.thumb_up_alt_outlined,
                        color: fbDarkPrimary,
                        size: ScreenUtil().setSp(20),
                      ),
                      label: CustomText(
                        text: (widget.numOfLikes == 0)
                            ? 'Like'
                            : widget.numOfLikes.toString(),
                        fontSize: ScreenUtil().setSp(12),
                        color: fbDarkPrimary,
                      ),
                    ),
                    TextButton.icon(
                      onPressed: () {},
                      icon: Icon(
                        Icons.comment,
                        color: fbDarkPrimary,
                        size: ScreenUtil().setSp(12),
                      ),
                      label: CustomText(
                        text: 'Comment',
                        fontSize: ScreenUtil().setSp(12),
                        color: fbDarkPrimary,
                      ),
                    ),
                    TextButton.icon(
                      onPressed: () {},
                      icon: Icon(
                        Icons.share,
                        color: fbDarkPrimary,
                        size: ScreenUtil().setSp(12),
                      ),
                      label: CustomText(
                        text: 'Share',
                        fontSize: ScreenUtil().setSp(12),
                        color: fbDarkPrimary,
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
