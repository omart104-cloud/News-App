import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:news_c17_st/di.dart';
import 'package:news_c17_st/screens/bloc/cubit.dart';
import 'package:news_c17_st/screens/bloc/states.dart';
import 'package:news_c17_st/screens/widgets/aritcle_item.dart';
import 'package:news_c17_st/screens/widgets/news_item_shimmer.dart';

class NewsData extends StatelessWidget {
  String catId;
  NewsData({required this.catId, super.key});
  var cubit = getIt<HomeCubit>();
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<HomeCubit, HomeStates>(
      listener: (context, state) {},
      builder: (context, state) {
        if (state is GetNewsLoadingState || state is SearchLoadingState) {
          return ListView.builder(
            itemBuilder: (context, index) => const NewsItemShimmer(),
            itemCount: 10,
          );
        }

        return ListView.builder(
          itemCount: cubit.articles.length,
          itemBuilder: (context, index) {
            return ArticleItem(article: cubit.articles[index]);
          },
        );
      },
    );
  }
}
