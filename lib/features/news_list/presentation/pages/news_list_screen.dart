import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart' hide Text;
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/news_bloc.dart';

class NewsListScreen extends StatelessWidget {
  const NewsListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body : BlocBuilder<NewsBloc, NewsState>(
        builder : (context, state) {
          if (state is NewsInitial) {
            return _buildInitial(context);
          }
          if (state is NewsLoading) {
            return const Center(child: CircularProgressIndicator(),);
          }
          if (state is NewsLoaded) {
            final newsList = state.newsList;
            return ListView.builder(
              itemCount: newsList.length,
              itemBuilder: (context, index) {
                final article = newsList[index];
                return ListTile(
                  title: Text(article.title),
                  subtitle: Text(article.description ?? ''),
                );
              },
            );
          }
          if (state is NewsError) {
            return Center(
              child: Text('Error: ${state.message}'),
            );
          }
          return const SizedBox.shrink();
        }


      ),
    );
  }

  Widget _buildInitial(BuildContext context){
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ElevatedButton.icon(
            onPressed: () {
              context.read<NewsBloc>().add(const FetchAllNews());
            },
            icon: const Icon(Icons.download),
            label: const Text('Load News'),
          ),
        ],
      ),
    );
  }

}
