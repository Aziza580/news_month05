import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lesson01_month05_news/core/di/service_locator.dart';
import 'package:lesson01_month05_news/core/router/app_router.gr.dart';
import 'package:lesson01_month05_news/features/news/domain/bloc/news_bloc.dart';
import 'package:lesson01_month05_news/features/news/domain/bloc/news_event.dart';
import 'package:lesson01_month05_news/features/news/domain/bloc/news_state.dart';
import 'package:lesson01_month05_news/features/news/domain/models/news_article_model.dart';
import 'package:lesson01_month05_news/features/news/ui/adapter/news_paging_adapter.dart';
import 'package:lesson01_month05_news/features/news/ui/widgets/everything_news_tile.dart';
import 'package:paging_view/paging_view.dart';

class EverythingPage extends StatefulWidget {
  const EverythingPage({super.key});

  @override
  State<EverythingPage> createState() => _EverythingPageState();
}

class _EverythingPageState extends State<EverythingPage> {
  late final NewsPagingAdapter pagingAdapter = getIt<NewsPagingAdapter>();

  @override
  void dispose() {
    pagingAdapter.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async {
            pagingAdapter.refresh();
          },
          child: PagingList<int, NewsArticleModel>.separated(
            dataSource: pagingAdapter,
            initialLoadingWidget: Center(
              child: CircularProgressIndicator.adaptive(),
            ),
            emptyWidget: Center(child: Text("Нет данных")),
            separatorBuilder: (_, _) => const SizedBox(height: 12),
            appendLoadingWidget: Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 12.0),
                child: CircularProgressIndicator.adaptive(),
              ),
            ),
            errorBuilder: (_, error, _) {
              return Center(child: Text(error.toString()));
            },
            builder: (context, article, index) {
              return EverythingNewsTile(
                article: article,
                onTap: () {
                  context.router.push(NewsDetailRoute(article: article));
                },
              );
            },
          ),
        ),
      ),
    );
  }
}