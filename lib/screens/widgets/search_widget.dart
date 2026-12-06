import 'package:flutter/material.dart';
import 'package:news_c17_st/screens/bloc/cubit.dart';

class SearchWidget extends StatefulWidget {
  final VoidCallback onClose;

  const SearchWidget({required this.onClose, super.key});

  @override
  State<SearchWidget> createState() => _SearchWidgetState();
}

class _SearchWidgetState extends State<SearchWidget> {
  final TextEditingController searchController = TextEditingController();

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: searchController,
      cursorColor: Theme.of(context).colorScheme.secondary,

      autofocus: true,
      style:  TextStyle(color: Theme.of(context).colorScheme.secondary),
      decoration: InputDecoration(
        prefixIcon:  Icon(Icons.search, color: Theme.of(context).colorScheme.secondary),
        hintText: "Search",
        hintStyle:  TextStyle(color: Theme.of(context).colorScheme.secondary),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide:  BorderSide(color:Theme.of(context).colorScheme.secondary),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide:  BorderSide(color: Theme.of(context).colorScheme.secondary),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide:  BorderSide(color: Theme.of(context).colorScheme.secondary),
        ),
        fillColor: Theme.of(context).colorScheme.primary,

        filled: true,
        contentPadding: const EdgeInsets.symmetric(horizontal: 20),
        suffixIcon: IconButton(
          icon:  Icon(Icons.close, color: Theme.of(context).colorScheme.secondary),
          onPressed: () {
            searchController.clear();
            widget.onClose();
          },
        ),
      ),

      onSubmitted: (value) {
        if (value.isNotEmpty) {
          HomeCubit.get(context).searchNews(value);
        }
      },
    );
  }
}
