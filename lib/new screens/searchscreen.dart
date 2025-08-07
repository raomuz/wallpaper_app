import 'dart:convert';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:http/http.dart' as http;
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:wallpaperapp/details.dart';

import '../model.dart';

class SearchScreen extends StatefulWidget {
  String myquery;

  SearchScreen({super.key, required this.myquery});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final scrollController = ScrollController();
  int _page = 1;
  List<Photos> searchwallpaperlist = [];
  List<Photos> searchResults = [];

  Future<List<Photos>?> getdata() async {
    final response = await http.get(
        Uri.parse(
            'https://api.pexels.com/v1/search?query=${widget.myquery}&page=$_page&per_page=80'),
        headers: {
          "Authorization":
              " 9Ffe36tWOK19nXY1np8GZ4NQLeoc8Ju9gr74da25S08fEWYquEuG8KGO"
        });
    var data = jsonDecode(response.body.toString());
    if (response.statusCode == 200) {
      for (Map<String, dynamic> i in data['photos']) {
        searchwallpaperlist.add(Photos.fromJson(i));
      }
      return searchwallpaperlist;
    } else {
      return throw Exception('No data found');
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
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Scaffold(
            body: Stack(
          children: [
            Material(
              elevation: 3,
              shadowColor: Colors.blueAccent,
              borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(42),
                  bottomRight: Radius.circular(45)),
              child: Container(
                decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                        bottomRight: Radius.circular(55),
                        bottomLeft: Radius.circular(55))),
                height: 105,
                // padding: const EdgeInsets.only(bottom: 670),
              ),
            ),
            Container(
              height: 150,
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
            Padding(
              padding: const EdgeInsets.only(top: 35, left: 10),
              child: BackButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                color: Colors.black,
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
                  } else if (searchwallpaperlist.isEmpty) {
                    return const Center(child: Text('No data found'));
                  } else {
                    return Container(
                      margin: const EdgeInsets.only(top: 111),
                      padding: const EdgeInsets.fromLTRB(7, 0, 7, 0),
                      child: GridView.builder(
                        padding: const EdgeInsets.only(top: 10),
                        itemCount: searchwallpaperlist.length,
                        controller: scrollController,
                        gridDelegate:
                            const SliverGridDelegateWithMaxCrossAxisExtent(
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
                                              webimageUrl:
                                                  searchwallpaperlist[index]
                                                      .src!
                                                      .large2x
                                                      .toString(),
                                            )));
                              },
                              child: CachedNetworkImage(
                                color: Colors.amber,
                                imageUrl: searchwallpaperlist[index]
                                    .src!
                                    .large2x
                                    .toString(),
                                imageBuilder: (context, imageProvider) =>
                                    Container(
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
                }),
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
          ],
        )));
  }

  ///for showing banner ads
  BannerAd? _bannerAd;
  bool AdLoaded = false;

  final adUnitId = 'ca-app-pub-5494343373330413/1169298124';
}
