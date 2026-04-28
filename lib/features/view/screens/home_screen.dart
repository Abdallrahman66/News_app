import 'package:flutter/material.dart';
import 'package:news_app/core/network/result_api.dart';
import 'package:news_app/features/Home/data/api/home_api.dart';

import 'package:news_app/features/Home/data/model/news_model.dart';

import 'package:news_app/features/view/widgets/image_item_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  static const routeName = 'HomeScreen';

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Articles> articles = [];
  bool isLoading = false;
  String errorMassage = "";

  @override
  void initState() {
    super.initState();
    getNews();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff202020),
      appBar: AppBar(
        backgroundColor: Color(0xff1877F2),
        title: Text('News App', style: Theme.of(context).textTheme.bodyLarge),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemBuilder: (context, index) {
          return ImageItemWidget(
            image: articles[index].urlToImage ?? dummyImage,
            title: articles[index].title ?? "",
            onTap: () {},
          );
        },
        itemCount: articles.length,
      ),
    );
  }

  Future<void> getNews() async {
    isLoading = true;
    setState(() {});
    final result = await HomeApi.getNews();
    switch (result) {
      case SuccessApi<NewsModel>():
        articles = result.data.articles ?? [];
        isLoading = false;
      case ErrorApi<NewsModel>():
        errorMassage = result.errorMassage;
        isLoading = true;

        break;
      default:
    }
    setState(() {});
  }
}

String dummyImage =
    'https://images.theconversation.com/files/651621/original/file-20250226-32-jxjhmy.jpg?ixlib=rb-4.1.0&rect=0%2C0%2C5991%2C3997&q=20&auto=format&w=320&fit=clip&dpr=2&usm=12&cs=strip';
