import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_c17_st/di.dart';
import 'package:news_c17_st/screens/bloc/cubit.dart';
import 'package:news_c17_st/screens/bloc/states.dart';
import 'package:news_c17_st/screens/views/app_drawer.dart';
import 'package:news_c17_st/screens/views/categories_view.dart';
import 'package:news_c17_st/screens/views/sources_view.dart';
import 'package:news_c17_st/screens/news_data.dart';
import 'package:news_c17_st/screens/widgets/search_widget.dart';

class HomeScreen extends StatelessWidget {
  static const String routeName = "/";
  final cubit = getIt<HomeCubit>();

  HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => cubit,
      child: BlocConsumer<HomeCubit, HomeStates>(
        bloc: cubit,
        listener: (context, state) {},
        builder: (context, state) {
          return Scaffold(
            drawer: cubit.isSearching
                ? null
                : AppDrawer(onDrawerClicked: cubit.onBackToCategories),
            appBar: AppBar(
              centerTitle: true,
              automaticallyImplyLeading: !cubit.isSearching,
              leading: cubit.isSearching
                  ? null
                  : Builder(
                      builder: (context) {
                        return IconButton(
                          icon: const Icon(Icons.menu),
                          onPressed: () => Scaffold.of(context).openDrawer(),
                        );
                      },
                    ),
              titleSpacing: cubit.isSearching ? 15 : null,
              title: cubit.isSearching
                  ? SearchWidget(
                      onClose: () {
                        cubit.disableSearch();
                      },
                    )
                  : Text(
                      cubit.selectedCategory == null
                          ? "Home"
                          : cubit.selectedCategory!.label,
                    ),
              actions: [
                if (!cubit.isSearching && cubit.selectedCategory != null)
                  IconButton(
                    icon: const Icon(Icons.search),
                    onPressed: () {
                      cubit.enableSearch();
                    },
                  ),
              ],
            ),
            body: cubit.isSearching
                ? NewsData(catId: cubit.selectedCategory!.id)
                : cubit.selectedCategory == null
                ? CategoriesView(onCategoryClicked: cubit.onCategorySelected)
                : SourcesView(catId: cubit.selectedCategory!.id),
          );
        },
      ),
    );
  }
}
