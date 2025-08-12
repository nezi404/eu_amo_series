import 'package:flutter/material.dart';
import 'package:flutter_app2_series/tv_show_data.dart';

class TvShow {
  String title;
  String stream;
  int rating;
  String summary;

  TvShow({
    required this.title,
    required this.stream,
    required this.rating,
    required this.summary,
  });
}

class TvShowModel extends ChangeNotifier{
  final List<TvShow> _tvShows = favTvShowList;
  List<TvShow> get tvShows => _tvShows;

  void addTvShow(TvShow tvShow, BuildContext context){
      tvShows.add(tvShow);
      notifyListeners();
      ScaffoldMessenger.of(context).clearSnackBars();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            '${tvShow.title} foi adicionada!',
            textAlign: TextAlign.center,
            ),
            duration: Duration(seconds: 3),
          )
      );
  }

  void removeTvShow(TvShow tvShow, BuildContext context){
      
      final index = tvShows.indexOf(tvShow);

      tvShows.remove(tvShow);
      notifyListeners();

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            '${tvShow.title} foi removido!',
            textAlign: TextAlign.center,
            ),
            duration: Duration(seconds: 3),
            action: SnackBarAction(
              label: 'DESFAZER', 
              onPressed: () {
                tvShows.insert(index, tvShow);
                notifyListeners();

            }),
          )
      );
  }

}
