import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:get/get.dart';

import '../../../core/core.dart';
import '../../../core/widgets/empty_view.dart';
import '../controller/home_controller.dart';
import '../widgets/home_post_card.dart';
import '../widgets/home_error_widget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: context.appColors.background,
      body: Container(),
    );
  }
}
