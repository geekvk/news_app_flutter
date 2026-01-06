import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:news_app/features/news_list/presentation/bloc/news_bloc.dart';
import 'package:news_app/features/news_list/presentation/pages/news_list_screen.dart';
import 'package:news_app/injection_container.dart';

class AppRouter {
  static final GoRouter appRouter = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) {
          return BlocProvider(
            create: (context) => sl<NewsBloc>(),
            child: NewsListScreen(),
          );
        }
      )
    ]
  );
}