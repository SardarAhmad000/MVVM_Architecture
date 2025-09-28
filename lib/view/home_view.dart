import 'package:flutter/material.dart';
import 'package:mvvm/data/response/status.dart';
import 'package:mvvm/utils/routes/routes_name.dart';
import 'package:mvvm/utils/utils.dart';
import 'package:mvvm/view_model/home_view_model.dart';
import 'package:mvvm/view_model/user_view_model.dart';
import 'package:provider/provider.dart';

import '../data/response/status.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  HomeViewViewModel homeViewViewModel =HomeViewViewModel();

  @override
  void initState() {
    // TODO: implement initState
    homeViewViewModel.fetchMoviesListApi();
    super.initState();

  }

  @override
  Widget build(BuildContext context) {
    final userPrefence = Provider.of<UserViewModel>(context);
    return Scaffold(
      backgroundColor: Colors.green,
      appBar: AppBar(
        backgroundColor: Colors.blue,
          automaticallyImplyLeading: false,
          actions: [
            InkWell(
              onTap:(){
                userPrefence.remove().then((value){
                  Navigator.pushNamed(context, RoutesName.login);
                });
              },
              child: Text('LogOut', style: TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.bold),),
            ),
            SizedBox(
              width: 20,
            )
          ],

          title: Text('Home Screen',style: TextStyle(color: Colors.white),),
      ),
      body: ChangeNotifierProvider<HomeViewViewModel>(
        create: (BuildContext context) => homeViewViewModel,
        child: Consumer<HomeViewViewModel>(builder: (context, value ,_){
          switch(value.moviesList.status){
            case Status.LOADING: return Center(child: CircularProgressIndicator());
            case Status.ERROR: return Center(child: Text(value.moviesList.message.toString()));
            case Status.COMPLETED:
              return ListView.builder(
                  itemCount: value.moviesList.data!.movies!.length,
                  itemBuilder: (context, index){
                    return Card(
                      child: ListTile(
                        leading: Image.network(
                            value.moviesList.data!.movies![index].posterurl.toString(),
                          errorBuilder: (context, error, stack){
                              return Icon(Icons.error, color: Colors.red,);
                          },
                          height: 40,
                          width: 40,
                          fit: BoxFit.cover,
                        ),
                        title: Text(value.moviesList.data!.movies![index].title.toString()),
                        subtitle: Text(value.moviesList.data!.movies![index].year.toString()),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(Utils.averageRating(value.moviesList.data!.movies![index].ratings!).toStringAsFixed(1)),
                            Icon(Icons.star,color: Colors.yellow)
                          ],
                        ),


                      ),
                    );
                  }
              );

            case null:throw UnimplementedError();
          }

          return Container();
        },
        )
      ),
    );
  }
}
