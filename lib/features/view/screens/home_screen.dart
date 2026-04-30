import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/features/Home/data/repo/data_source/home_local_data_source_imp.dart';
import 'package:news_app/features/Home/data/repo/data_source/home_remote_data_source_imp.dart';
import 'package:news_app/features/Home/data/repo/repository/home_repository_imp.dart';

import 'package:news_app/features/view/widgets/image_item_widget.dart';
import 'package:news_app/features/view_model/home_cubit.dart';
import 'package:news_app/features/view_model/home_state.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  static const routeName = 'HomeScreen';

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final HomeCubit _cubit;

  void initState() {
    super.initState();
    var dataSource = HomeRemoteDataSourceImp();
    var repo = HomeRepositoryImp(dataSource);
    _cubit = HomeCubit(repository: repo);
    _cubit.getNews();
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
      body: BlocBuilder<HomeCubit, HomeState>(
        bloc: _cubit,
        builder: (context, state) {
          if (state is LoadingHomeState) {
            return Center(child: CircularProgressIndicator());
          }
          if (state is SuccessHomeState) {
            return ListView.builder(
              itemBuilder: (context, index) {
                return ImageItemWidget(
                  image: state.articles[index].urlToImage ?? dummyImage,
                  title: state.articles[index].title ?? "",
                  onTap: () {},
                );
              },
              itemCount: state.articles.length,
            );
          }
          if (state is ErrorHomeState) {
            return Center(
              child: Text(
                state.errorMassage,
                style: TextStyle(fontSize: 30, color: Color(0xffFFFFFF)),
              ),
            );
          }
          return SizedBox.shrink();
        },
      ),
    );
  }
}

String dummyImage =
    'https://images.theconversation.com/files/651621/original/file-20250226-32-jxjhmy.jpg?ixlib=rb-4.1.0&rect=0%2C0%2C5991%2C3997&q=20&auto=format&w=320&fit=clip&dpr=2&usm=12&cs=strip';
