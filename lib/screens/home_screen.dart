import 'package:flutter/material.dart';
import 'package:news_c17_st/models/category_model.dart';
import 'package:news_c17_st/screens/views/app_drawer.dart';
import 'package:news_c17_st/screens/views/categories_view.dart';
import 'package:news_c17_st/screens/views/sources_view.dart';
import 'package:news_c17_st/screens/news_data.dart';
import 'package:news_c17_st/screens/widgets/search_widget.dart';

class HomeScreen extends StatefulWidget {
  static const String routeName = "/";

  HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isSearching = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: isSearching ? null : AppDrawer(onDrawerClicked: onDrawerClicked),
      appBar: AppBar(
        centerTitle: true,
        automaticallyImplyLeading: !isSearching,
        leading: isSearching
            ? null
            : Builder(
                builder: (context) {
                  return IconButton(
                    icon: const Icon(Icons.menu),
                    onPressed: () => Scaffold.of(context).openDrawer(),
                  );
                },
              ),
        titleSpacing: isSearching ? 15 : null,
        title: isSearching
            ? SearchWidget(
                onClose: () {
                  setState(() {
                    isSearching = false;
                  });
                },
              )
            : Text(selectedCategory == null ? "Home" : selectedCategory!.label),
        actions: [
          if (!isSearching && selectedCategory != null)
            IconButton(
              icon: const Icon(Icons.search),
              onPressed: () {
                setState(() {
                  isSearching = true;
                });
              },
            ),
        ],
      ),
      body: isSearching
          ? const NewsData()
          : selectedCategory == null
          ? CategoriesView(onCategoryClicked: onCategoryClicked)
          : SourcesView(catId: selectedCategory!.id),
    );
  }

  CategoryModel? selectedCategory;

  onDrawerClicked() {
    selectedCategory = null;
    setState(() {});
    Navigator.pop(context);
  }

  onCategoryClicked(CategoryModel category) {
    selectedCategory = category;
    setState(() {});
  }
}
