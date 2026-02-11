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
      autofocus: true,
      style: const TextStyle(color: Colors.black),
      decoration: InputDecoration(
        prefixIcon: const Icon(Icons.search, color: Colors.black),
        hintText: "Search",
        hintStyle: const TextStyle(color: Colors.black),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Colors.black),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Colors.black),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Colors.black),
        ),
        fillColor: Colors.white,
        filled: true,
        contentPadding: const EdgeInsets.symmetric(horizontal: 20),
        suffixIcon: IconButton(
          icon: const Icon(Icons.close, color: Colors.black),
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
