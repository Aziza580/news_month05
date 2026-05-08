import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lesson01_month05_news/core/di/service_locator.dart';
import 'package:lesson01_month05_news/features/news/domain/bloc/news_bloc.dart';
import 'package:lesson01_month05_news/features/news/domain/bloc/news_event.dart';
import 'package:lesson01_month05_news/features/news/domain/bloc/news_state.dart';
import 'package:lesson01_month05_news/features/news/ui/news_detail_page.dart';

import 'widgets/news_tile.dart';

@RoutePage()
class NewsPage extends StatefulWidget {
  const NewsPage({super.key});

  @override
  State<NewsPage> createState() => _NewsPageState();
}

class _NewsPageState extends State<NewsPage> {
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<NewsBloc>()..add(GetNewsEvent('tec'))
      ,
      child: Builder(
        builder: (context) {
          return Scaffold(
            body: SafeArea(
              child: Column(
                children: [
                  Padding(padding: const EdgeInsets.all(20),
                  child: TextField(
                    controller: _controller,
                    decoration: InputDecoration(
                      hintText: 'Поиск...',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      suffixIcon: IconButton(
                        icon: const Icon(Icons.search),
                        onPressed: () {
                          print('SEARCH CLICK');
                          if (_controller.text.trim().isNotEmpty) {
                            context.read<NewsBloc>().add(GetNewsEvent( _controller.text.trim()),);
                          }
                        }, 
                         ),
          
                    ),
                    onSubmitted: (value) {
                      if(value.trim().isNotEmpty) {
                        context.read<NewsBloc>().add(GetNewsEvent(value.trim()));
                      }
                      //context.read<NewsBloc>().add(GetNewsEvent(''));
                    },
                  ),
                  ),
                  Expanded( //
                child: 
                  BlocBuilder<NewsBloc, NewsState>(
                    builder: (context, state) {
                      if (state is NewsLoading) {
                        return Center(child: CircularProgressIndicator());
                      }
                  
                      if (state is NewsFailure) {
                        return Center(
                          child: Text(
                            "Ошибка запроса ${state.message}",
                            style: TextStyle(fontSize: 22, color: Colors.red),
                          ),
                        );
                      }
                  
                      if (state is NewsSuccess) {
                        final list = state.news;
                  
                        return Padding(
                          padding: EdgeInsets.all(20),
                        child: 
                        GridView.builder(
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2, //количество элементов в горизонтальном ряду (для вертикальной сетки).
                            mainAxisSpacing: 30,//отступ между элементами вдоль оси прокрутки (вертикально).
                            crossAxisSpacing: 20,//отступ между элементами поперек оси прокрутки (горизонтально).
                            childAspectRatio: 0.5,
                            ),
                          itemCount: list.length,
                          itemBuilder: (context, pos) {
                            final news = list[pos];
                  
                            return GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (context) => NewsDetailPage(article: news))
                                );
                                },
                                child: NewsTile(article: news),
                            );
                          },
                        ),
                        );
                      }
                  
                      return SizedBox();
                    },
                  ),
                
              ),//
                ],
              ),
              
              // Expanded( //
              //   child: 
              //     BlocBuilder<NewsBloc, NewsState>(
              //       builder: (context, state) {
              //         if (state is NewsLoading) {
              //           return Center(child: CircularProgressIndicator());
              //         }
                  
              //         if (state is NewsFailure) {
              //           return Center(
              //             child: Text(
              //               "Ошибка запроса ${state.message}",
              //               style: TextStyle(fontSize: 22, color: Colors.red),
              //             ),
              //           );
              //         }
                  
              //         if (state is NewsSuccess) {
              //           final list = state.news;
                  
              //           return Padding(
              //             padding: EdgeInsets.all(20),
              //           child: 
              //           GridView.builder(
              //             gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              //               crossAxisCount: 2, //количество элементов в горизонтальном ряду (для вертикальной сетки).
              //               mainAxisSpacing: 30,//отступ между элементами вдоль оси прокрутки (вертикально).
              //               crossAxisSpacing: 20,//отступ между элементами поперек оси прокрутки (горизонтально).
              //               childAspectRatio: 0.5,
              //               ),
              //             itemCount: list.length,
              //             itemBuilder: (context, pos) {
              //               final news = list[pos];
                  
              //               return GestureDetector(
              //                 onTap: () {
              //                   Navigator.push(
              //                     context,
              //                     MaterialPageRoute(builder: (context) => NewsDetailPage(article: news))
              //                   );
              //                   },
              //                   child: NewsTile(article: news),
              //               );
              //             },
              //           ),
              //           );
              //         }
                  
              //         return SizedBox();
              //       },
              //     ),
                
              // ),//
            ),
          );
        }
      ),
    );
  }
}