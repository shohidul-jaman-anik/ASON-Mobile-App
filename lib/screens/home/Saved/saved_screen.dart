import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

import '../../../utils/constants.dart';
import '../../../utils/text_styles.dart';



class SavedScreen extends StatefulWidget {
  const SavedScreen({super.key});

  @override
  State<SavedScreen> createState() => _SavedScreenState();
}

class _SavedScreenState extends State<SavedScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Saved'),
        titleTextStyle: titleMediumText(context).copyWith(),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0.r),
        child: Column(
          children: [
            ListView.builder(
                itemCount: 4,
                itemBuilder: (context, index) {
                  return Slidable(
                    endActionPane: ActionPane(
                      extentRatio: 0.3,
                      motion: const BehindMotion(),
                      children: [
                        SlidableAction(
                          onPressed: (v) {
                            showDialog(
                              context: context,
                              builder: (_) => AlertDialog(
                                title: Text(
                                  'Delete',
                                  style: boldText,
                                ),
                                // contentPadding: EdgeInsets.all(10),
                                content: Text(
                                  'Are you sure you want to delete this chat?',
                                  style: normalText.copyWith(fontSize: 12.5.sp),
                                ),
                                actions: [
                                  TextButton(
                                    style: TextButton.styleFrom(
                                      foregroundColor: Colors.black,
                                    ),
                                    onPressed: () {
                                      Navigator.pop(context);
                                    },
                                    child: Text(
                                      'Cancel',
                                      style: boldText,
                                    ),
                                  ),
                                  TextButton(
                                    style: TextButton.styleFrom(
                                      foregroundColor: Colors.black,
                                    ),
                                    onPressed: () {
                                      Navigator.pop(context);
                                    },
                                    child: Text(
                                      'Delete',
                                      style: boldText,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                          borderRadius: BorderRadius.only(
                            topRight: Radius.circular(12.r),
                            bottomRight: Radius.circular(12.r),
                          ),
                          backgroundColor: Colors.red,
                          icon: Icons.delete,
                        ),
                      ],
                    ),
                    child: Container(
                      height: 100.h,
                      margin: const EdgeInsets.symmetric(vertical: 5),
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: const Color(0xffF7F7F7),
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      padding:  EdgeInsets.all(12.r),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'New Chat',
                            style: boldText,
                          ),
                          space1,
                          const Text(
                            'Finding happiness is a deeply persona... ',
                            maxLines: 1,
                          ),
                          space1,
                          Align(
                            alignment: Alignment.centerRight,
                            child: Text(
                              '3 July 2024 1:00 PM',
                              style: mediumText.copyWith(
                                color: const Color(0xFF414040),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
          ],
        ),
      ),
    );
  }
}
