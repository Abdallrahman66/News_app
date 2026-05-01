import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/features/Home/domain/use_case/get_news_use_case.dart';

import 'package:news_app/features/Home/presentation/view/widgets/image_item_widget.dart';
import 'package:news_app/features/Home/presentation/view_model/home_cubit.dart';
import 'package:news_app/features/Home/presentation/view_model/home_state.dart';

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
  
    _cubit = HomeCubit(getNewsUseCaseInjectable());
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
                  image: state.articles[index].urlToImage ,
                  title: state.articles[index].title,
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
