import 'package:amazon_clone_app/common/utils/loader_provider.dart';
import 'package:amazon_clone_app/common/widgets/app_loader.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CustomLoader extends StatelessWidget {
  final Color color;
  const CustomLoader({super.key, required this.color});
  @override
  Widget build(BuildContext context) {
    return Consumer<LoaderProvider>(
      builder: (context, loader, child) {
        if (!loader.isLoading) return const SizedBox.shrink();
        return Container(child: AppLoader(color: color));
      },
    );
  }
}
