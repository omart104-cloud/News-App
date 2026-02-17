import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:news_c17_st/di.dart';
import 'package:news_c17_st/screens/bloc/cubit.dart';
import 'package:news_c17_st/screens/bloc/states.dart';
import 'package:news_c17_st/screens/news_data.dart';
import 'package:news_c17_st/screens/widgets/source_item_shimmer.dart';

class SourcesView extends StatefulWidget {
  final String catId;

  const SourcesView({super.key, required this.catId});

  @override
  State<SourcesView> createState() => _SourcesViewState();
}

class _SourcesViewState extends State<SourcesView> {
  var cubit = getIt<HomeCubit>();

  @override
  void initState() {
    super.initState();
    cubit.getSources(widget.catId);
  }

  @override
  void didUpdateWidget(covariant SourcesView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.catId != oldWidget.catId) {
      cubit.getSources(widget.catId);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<HomeCubit, HomeStates>(
      bloc: cubit,
      listener: (context, state) {},
      builder: (context, state) {
        if (state is GetSourcesLoadingState) {
          return Column(
            children: [
              SizedBox(
                height: 50,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemBuilder: (context, index) => const SourceItemShimmer(),
                  separatorBuilder: (context, index) =>
                      const SizedBox(width: 12),
                  itemCount: 6,
                ),
              ),
            ],
          );
        }
        if (state is GetSourcesErrorState) {
          return  Center(child: Text(state.error));
        }

        return Column(
          children: [
            DefaultTabController(
              length: cubit.sources.length,
              initialIndex: cubit.selectedIndex,
              child: TabBar(
                isScrollable: true,
                onTap: (value) {
                  cubit.onTabChanges(value);
                },
                dividerColor: Colors.transparent,
                labelStyle: GoogleFonts.inter(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.secondary
                ),
                unselectedLabelStyle: GoogleFonts.inter(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Theme.of(context).colorScheme.secondary
                ),
                labelColor: Theme.of(context).colorScheme.secondary,
                unselectedLabelColor: Theme.of(context).colorScheme.secondary,
                indicatorColor: Theme.of(context).colorScheme.secondary,
                padding: EdgeInsets.zero,
                tabAlignment: TabAlignment.start,
                tabs: cubit.sources
                    .map((e) => Tab(child: Text(e.name ?? "")))
                    .toList(),
              ),
            ),
            Expanded(child: NewsData(catId: widget.catId)),
          ],
        );
      },
    );
  }
}
