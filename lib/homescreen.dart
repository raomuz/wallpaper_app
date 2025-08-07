import 'dart:convert';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:http/http.dart' as http;
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:wallpaperapp/details.dart';
import 'package:wallpaperapp/new%20screens/latest.dart';
import 'package:wallpaperapp/new%20screens/mountain.dart';
import 'package:wallpaperapp/new%20screens/nature.dart';
import 'package:wallpaperapp/new%20screens/ocean.dart';
import 'package:wallpaperapp/new%20screens/popular.dart';
import 'package:wallpaperapp/new%20screens/searchscreen.dart';
import 'package:wallpaperapp/new%20screens/street.dart';

import 'model.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String query = '';

  final scrollController = ScrollController();
  int _page = 1;
  SearchController _searchController = SearchController();
  List<Photos> wallpaperlist = [];
  List<Photos> searchwallpaperlist = [];

  Future<List<Photos>> getdata() async {
    final response = await http.get(
        Uri.parse(
            'https://api.pexels.com/v1/search?query=famous&page=$_page&per_page=80'),
        headers: {
          "Authorization":
              " 9Ffe36tWOK19nXY1np8GZ4NQLeoc8Ju9gr74da25S08fEWYquEuG8KGO"
        });
    var data = jsonDecode(response.body.toString());
    if (response.statusCode == 200) {
      for (Map<String, dynamic> i in data['photos']) {
        wallpaperlist.add(
          Photos.fromJson(i),
        );
      }
      return wallpaperlist;
    } else {
      return wallpaperlist;
    }
  }

  @override
  void initState() {
    super.initState();
    scrollController.addListener(() {
      if (scrollController.position.pixels ==
          scrollController.position.maxScrollExtent) {
        _loadMoreImages();
      }
    });
  }

  void _loadMoreImages() {
    setState(() {
      _page++;
    });
    getdata();
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(children: [
        Material(
          elevation: 0.7,
          shadowColor: Colors.blueAccent,
          borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(42),
              bottomRight: Radius.circular(45)),
          child: Container(
            height: 150,
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                  bottomRight: Radius.circular(55),
                  bottomLeft: Radius.circular(55)),
            ),
          ),
        ),
        Container(
            margin: const EdgeInsets.fromLTRB(22, 80, 22, 0),
            child: SizedBox(
              height: 50,
              child: Material(
                elevation: 0,
                child: SearchBar(
                    backgroundColor: MaterialStateColor.resolveWith(
                        (states) => Colors.white),
                    hintText: 'Search for wallpaper',
                    keyboardType: TextInputType.text,
                    overlayColor: MaterialStateProperty.all(Colors.white),
                    controller: _searchController,
                    onChanged: (text) {
                      setState(() {
                        query = text;
                      });
                    },
                    trailing: [
                      InkWell(
                          onTap: () {
                            _searchController.clear();
                          },
                          child: const Padding(
                            padding: EdgeInsets.only(right: 10),
                            child: Icon(Icons.clear),
                          )),
                      Padding(
                        padding: const EdgeInsets.only(right: 12),
                        child: InkWell(
                            onTap: () {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => SearchScreen(
                                            myquery: query,
                                          )));
                            },
                            child: const Icon(Icons.search)),
                      ),
                    ]),
              ),
            )),
        Container(
          height: 110,
          // padding: const EdgeInsets.only(bottom: 670),
          child: Center(
            child: RichText(
              text: const TextSpan(
                  text: '4K',
                  style: TextStyle(
                      color: Colors.red,
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                      fontStyle: FontStyle.italic),
                  children: [
                    TextSpan(
                        text: 'Wallpaper',
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 25,
                            fontStyle: FontStyle.italic,
                            fontWeight: FontWeight.bold))
                  ]),
            ),
          ),
        ),
        Container(
          margin: const EdgeInsets.only(top: 160),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 3),
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const Latest()));
                    },
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        elevation: 1,
                        shadowColor: Colors.blueAccent),
                    child: const Text(
                      'Latest',
                      style: TextStyle(
                          fontWeight: FontWeight.w900,
                          color: Colors.black,
                          fontStyle: FontStyle.italic,
                          fontSize: 15),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 5),
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const Popular()));
                    },
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        elevation: 1,
                        shadowColor: Colors.blueAccent),
                    child: const Text(
                      'Popular',
                      style: TextStyle(
                          fontWeight: FontWeight.w900,
                          color: Colors.black,
                          fontStyle: FontStyle.italic,
                          fontSize: 15),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 5),
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const Nature()));
                    },
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        elevation: 1,
                        shadowColor: Colors.blueAccent),
                    child: const Text(
                      'Nature',
                      style: TextStyle(
                          fontWeight: FontWeight.w900,
                          color: Colors.black,
                          fontStyle: FontStyle.italic,
                          fontSize: 15),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 5),
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const Ocean()));
                    },
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        elevation: 1,
                        shadowColor: Colors.blueAccent),
                    child: const Text(
                      'Ocean',
                      style: TextStyle(
                          fontWeight: FontWeight.w900,
                          color: Colors.black,
                          fontStyle: FontStyle.italic,
                          fontSize: 15),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 5),
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const Mountain()));
                    },
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        elevation: 1,
                        shadowColor: Colors.blueAccent),
                    child: const Text(
                      'Mountain',
                      style: TextStyle(
                          fontWeight: FontWeight.w900,
                          color: Colors.black,
                          fontStyle: FontStyle.italic,
                          fontSize: 15),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(5, 0, 3, 0),
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const Street()));
                    },
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        elevation: 1,
                        shadowColor: Colors.blueAccent),
                    child: const Text(
                      'Street',
                      style: TextStyle(
                          fontWeight: FontWeight.w900,
                          color: Colors.black,
                          fontStyle: FontStyle.italic,
                          fontSize: 15),
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
        FutureBuilder(
          future: getdata(),
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return Center(
                  child: LoadingAnimationWidget.flickr(
                      leftDotColor: Colors.black,
                      rightDotColor: Colors.red,
                      size: 20));
            } else if (wallpaperlist.isEmpty) {
              return const Center(child: Text('Please check your connection'));
            } else {
              return Container(
                margin: const EdgeInsets.only(top: 65),
                padding: const EdgeInsets.fromLTRB(7, 149, 7, 0),
                child: GridView.builder(
                  padding: const EdgeInsets.only(top: 5),
                  itemCount: wallpaperlist.length,
                  controller: scrollController,
                  gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    maxCrossAxisExtent: 250,
                    childAspectRatio: 0.7,
                  ),
                  itemBuilder: ((context, index) {
                    return ClipRRect(
                      borderRadius: BorderRadius.circular(19),
                      child: InkWell(
                        onTap: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => Details(
                                        webimageUrl: wallpaperlist[index]
                                            .src!
                                            .large2x
                                            .toString(),
                                      )));
                        },
                        child: CachedNetworkImage(
                          color: Colors.amber,
                          imageUrl:
                              wallpaperlist[index].src!.large2x.toString(),
                          imageBuilder: (context, imageProvider) => Container(
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                  image: imageProvider,
                                  fit: BoxFit.cover,
                                  colorFilter: const ColorFilter.mode(
                                      Colors.white, BlendMode.colorBurn)),
                            ),
                          ),
                          placeholder: (context, url) => Center(
                              child: LoadingAnimationWidget.flickr(
                                  leftDotColor: Colors.black,
                                  rightDotColor: Colors.red,
                                  size: 20)),
                          errorWidget: (context, url, error) =>
                              const Icon(Icons.error),
                        ),
                      ),
                    );
                  }),
                ),
              );
            }
          },
        ),
        Align(
          alignment: Alignment.bottomCenter,
          child: Container(
            height: 60,
            child: AdWidget(
              ad: BannerAd(
                  size: AdSize.banner,
                  adUnitId: adUnitId,
                  listener: BannerAdListener(onAdLoaded: (ad) {
                    _bannerAd = ad as BannerAd?;
                    setState(() {
                      AdLoaded = true;
                    });
                  }, onAdFailedToLoad: (ad, error) {
                    ad.dispose();
                  }),
                  request: AdRequest())
                ..load(),
            ),
          ),
        ),
      ]),
    );
  }

  ///for showing banner ads
  BannerAd? _bannerAd;
  bool AdLoaded = false;

  final adUnitId = 'ca-app-pub-5494343373330413/1169298124';
}
