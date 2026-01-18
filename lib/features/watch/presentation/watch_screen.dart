import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tentwentytask/core/constants/colors.dart';
import 'package:tentwentytask/core/constants/images.dart';
import 'package:tentwentytask/core/utils/custom_snack_bar_widget.dart';
import 'package:tentwentytask/core/utils/enums/state_type_enum.dart';
import 'package:tentwentytask/features/watch/data/models/upcomming_movies_response_model.dart';
import 'package:tentwentytask/features/watch/presentation/bloc/watch_bloc.dart';
import 'package:tentwentytask/features/watch/presentation/bloc/watch_event.dart';
import 'package:tentwentytask/features/watch/presentation/bloc/watch_state.dart';
import 'package:tentwentytask/routes/routes_name.dart';
import 'package:tentwentytask/core/widgets/custom_search_widget.dart';

class WatchScreen extends StatefulWidget {
  const WatchScreen({super.key});

  @override
  State<WatchScreen> createState() => _WatchScreenState();
}

class _WatchScreenState extends State<WatchScreen> {
  bool isSearch = false;
  TextEditingController _searchController = TextEditingController();
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    context.read<WatchBloc>().add(FetchUpcommingMovies());

    // Debounce search input
    _searchController.addListener(() {
      if (_debounce?.isActive ?? false) _debounce!.cancel();
      _debounce = Timer(const Duration(milliseconds: 300), () {
        if (mounted) setState(() {});
      });
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    _debounce?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            Align(
              alignment: Alignment.topLeft,
              child: Image.asset(
                AppImages.appbarimage,
                height: 60,
                fit: BoxFit.contain,
              ),
            ),
            const SizedBox(height: 20),

            // Header or Search Bar
            if (!isSearch)
              BlocBuilder<WatchBloc, WatchState>(
                builder: (context, state) {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Watch",
                        style: GoogleFonts.poppins(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: AppColors.blackColor,
                        ),
                      ),
                      if (state.upcomingMoviesResponse?.results?.isNotEmpty ==
                          true)
                        IconButton(
                          onPressed: () {
                            setState(() {
                              isSearch = true;
                            });
                          },
                          icon: const Icon(Icons.search),
                        ),
                    ],
                  );
                },
              )
            else
              CustomSearchBar(
                controller: _searchController,
                hintText: "TV shows, movies and more",
                onChanged: (value) {},
              ),

            const SizedBox(height: 20),

            Expanded(
              child: BlocBuilder<WatchBloc, WatchState>(
                builder: (context, state) {
                  final allMovies = state.upcomingMoviesResponse?.results ?? [];

                  if (state.stateType == StateType.loading &&
                      state.type == "upcomming_movies") {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (allMovies.isEmpty) {
                    return const Center(
                      child: Text("No upcoming movies found"),
                    );
                  }

                  // Filtered movies based on search input
                  final filteredMovies = _searchController.text.isEmpty
                      ? allMovies
                      : allMovies
                            .where(
                              (movie) =>
                                  movie.title?.toLowerCase().contains(
                                    _searchController.text.toLowerCase(),
                                  ) ??
                                  false,
                            )
                            .toList();

                  if (filteredMovies.isEmpty) {
                    return const Center(child: Text("No movies found"));
                  }

                  // If search is active and text is not empty, show searchItem ListView
                  if (isSearch && _searchController.text.isNotEmpty) {
                    return ListView.builder(
                      itemCount: filteredMovies.length,
                      itemBuilder: (context, index) {
                        final movie = filteredMovies[index];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 5),
                          child: searchItem(movie),
                        );
                      },
                    );
                  }

                  return isSearch
                      ? GridView.builder(
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                mainAxisSpacing: 10,
                                crossAxisSpacing: 10,
                                childAspectRatio: 1.4,
                              ),
                          itemCount: filteredMovies.length,
                          itemBuilder: (context, index) {
                            final movie = filteredMovies[index];
                            return _buildMovieItem(movie, height);
                          },
                        )
                      : ListView.builder(
                          itemCount: filteredMovies.length,
                          itemBuilder: (context, index) {
                            final movie = filteredMovies[index];
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 16),
                              child: _buildMovieItem(movie, height),
                            );
                          },
                        );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMovieItem(Movie movie, double height) {
    return InkWell(
      onTap: () {
        context.push(RoutesName.movieDetail, extra: {"moviesData": movie});
      },
      child: SizedBox(
        height: height * 0.22,
        child: Stack(
          children: [
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                image: DecorationImage(
                  image: NetworkImage(
                    movie.posterPath != null
                        ? 'https://image.tmdb.org/t/p/w500${movie.posterPath}'
                        : 'https://via.placeholder.com/500x300',
                  ),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [Colors.black.withOpacity(0.7), Colors.transparent],
                ),
              ),
            ),
            Positioned(
              bottom: 15,
              left: 15,
              right: 15,
              child: Text(
                movie.title ?? "",
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget searchItem(Movie movieData) {
    final double imageWidth = 140;
    final double imageHeight = 150;

    return InkWell(
      onTap: () {
        context.push(RoutesName.movieDetail, extra: {"moviesData": movieData});
      },
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(8),
        margin: const EdgeInsets.symmetric(vertical: 5),
        decoration: BoxDecoration(
          color: AppColors.lightGreyColor,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            // Image
            Container(
              width: imageWidth,
              height: imageHeight,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                image: DecorationImage(
                  image: movieData.posterPath != null
                      ? NetworkImage(
                          'https://image.tmdb.org/t/p/w500${movieData.posterPath}',
                        )
                      : NetworkImage('https://via.placeholder.com/100x150'),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(width: 12),

            // Title
            Expanded(
              child: Text(
                movieData.title ?? "",
                style: const TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 16,
                ),
                softWrap: true,
              ),
            ),

            IconButton(
              onPressed: () {},
              icon: Icon(Icons.more_horiz, color: AppColors.secondaryColor),
            ),
          ],
        ),
      ),
    );
  }
}
