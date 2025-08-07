import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:flutter_media_downloader/flutter_media_downloader.dart';
import 'package:flutter_wallpaper_manager/flutter_wallpaper_manager.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

class Details extends StatefulWidget {
  final String webimageUrl;

  const Details({super.key, required this.webimageUrl});

  @override
  State<Details> createState() => _DetailsState();
}

class _DetailsState extends State<Details> {
  final flutterDownload = MediaDownload();
  bool isLoadAd = false;

  Future<String?> setLockScreen() async {
    int location = WallpaperManager
        .LOCK_SCREEN; // or location = WallpaperManager.LOCK_SCREEN;
    final file = await DefaultCacheManager()
        .getSingleFile(widget.webimageUrl.toString());
    WallpaperManager.setWallpaperFromFile(file.path, location);
    return null;
  }

  Future<String?> setHomeScreen() async {
    int location = WallpaperManager
        .HOME_SCREEN; // or location = WallpaperManager.LOCK_SCREEN;
    final file = await DefaultCacheManager()
        .getSingleFile(widget.webimageUrl.toString());
    WallpaperManager.setWallpaperFromFile(file.path, location);
    return null;
  }

  Future<String?> setBothScreens() async {
    int location = WallpaperManager
        .BOTH_SCREEN; // or location = WallpaperManager.LOCK_SCREEN;
    final file = await DefaultCacheManager()
        .getSingleFile(widget.webimageUrl.toString());
    WallpaperManager.setWallpaperFromFile(file.path, location);
    return null;
  }

  @override
  void initState() {
    super.initState();
    loadAd();
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Stack(
          children: [
            CachedNetworkImage(
              color: Colors.amber,
              imageUrl: widget.webimageUrl,
              imageBuilder: (context, imageProvider) => Container(
                decoration: BoxDecoration(
                  image: DecorationImage(
                      image: imageProvider,
                      fit: BoxFit.cover,
                      colorFilter: const ColorFilter.mode(
                          Colors.white, BlendMode.colorBurn)),
                ),
              ),
              placeholder: (context, url) => const Center(
                child: CircularProgressIndicator(
                  color: Colors.redAccent,
                ),
              ),
              errorWidget: (context, url, error) => const Icon(Icons.error),
            ),
            Container(
              padding: const EdgeInsets.only(bottom: 10),
              alignment: Alignment.bottomCenter,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: 7),
                    child: CircleAvatar(
                      radius: 30,
                      backgroundColor: Colors.white,
                      child: IconButton(
                        icon: const Icon(
                          Icons.arrow_back,
                          color: Colors.black,
                          size: 40,
                        ),
                        onPressed: () {
                          Navigator.pop(context);
                        },
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right: 7),
                    child: CircleAvatar(
                      radius: 30,
                      backgroundColor: Colors.white,
                      child: IconButton(
                        icon: const Icon(
                          Icons.image,
                          color: Colors.black,
                          size: 40,
                        ),
                        onPressed: () async {
                          showDialog(
                              context: context,
                              builder: (BuildContext context) {
                                return AlertDialog(
                                  title:
                                      Center(child: Text('Set as Wallpaper')),
                                  actions: [
                                    Center(
                                        child: TextButton(
                                            onPressed: () {
                                              setHomeScreen();
                                              Navigator.pop(context);
                                              Fluttertoast.showToast(
                                                msg: 'Successfully changed....',
                                                toastLength: Toast.LENGTH_LONG,
                                                gravity:
                                                    ToastGravity.BOTTOM_LEFT,
                                                timeInSecForIosWeb: 1,
                                                backgroundColor: Colors.black,
                                                textColor: Colors.white,
                                                fontSize: 16.0,
                                              );
                                            },
                                            child: Text(
                                              "Home Screen",
                                              style: TextStyle(
                                                  fontSize: 18,
                                                  color: Colors.blueAccent),
                                            ))),
                                    Center(
                                        child: TextButton(
                                            onPressed: () {
                                              setLockScreen();
                                              Navigator.pop(context);
                                              Fluttertoast.showToast(
                                                msg: 'Successfully changed....',
                                                toastLength: Toast.LENGTH_LONG,
                                                gravity:
                                                    ToastGravity.BOTTOM_LEFT,
                                                timeInSecForIosWeb: 1,
                                                backgroundColor: Colors.black,
                                                textColor: Colors.white,
                                                fontSize: 16.0,
                                              );
                                            },
                                            child: Text("Lock Screen",
                                                style: TextStyle(
                                                    fontSize: 18,
                                                    color:
                                                        Colors.blueAccent)))),
                                    Center(
                                        child: TextButton(
                                            onPressed: () {
                                              setBothScreens();
                                              Navigator.pop(context);
                                              Fluttertoast.showToast(
                                                msg: 'Successfully changed....',
                                                toastLength: Toast.LENGTH_LONG,
                                                gravity:
                                                    ToastGravity.BOTTOM_LEFT,
                                                timeInSecForIosWeb: 1,
                                                backgroundColor: Colors.black,
                                                textColor: Colors.white,
                                                fontSize: 16.0,
                                              );
                                            },
                                            child: Text("Both Screens",
                                                style: TextStyle(
                                                    fontSize: 18,
                                                    color:
                                                        Colors.blueAccent)))),
                                    Center(
                                        child: TextButton(
                                            onPressed: () {
                                              Navigator.pop(context);
                                            },
                                            child: Text('Cancel',
                                                style: TextStyle(
                                                    fontSize: 18,
                                                    color: Colors.blueAccent))))
                                  ],
                                );
                              });
                        },
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right: 7),
                    child: CircleAvatar(
                      radius: 30,
                      backgroundColor: Colors.white,
                      child: IconButton(
                        icon: const Icon(
                          Icons.share,
                          color: Colors.black,
                          size: 40,
                        ),
                        onPressed: () async {
                          final uri = Uri.parse(widget.webimageUrl);
                          final res = await http.get(uri);
                          final bytes = res.bodyBytes;
                          final temp = await getTemporaryDirectory();
                          final path = '${temp.path}/image.jpg';
                          File(path).writeAsBytesSync(bytes);
                          await Share.shareFiles([path]);
                        },
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right: 7),
                    child: CircleAvatar(
                      radius: 30,
                      backgroundColor: Colors.white,
                      child: IconButton(
                        icon: const Icon(
                          Icons.download,
                          color: Colors.black,
                          size: 40,
                        ),
                        onPressed: () {
                          showDialog(
                              context: context,
                              builder: (BuildContext context) {
                                return AlertDialog(
                                  title:
                                      Center(child: Text('Are you Agree...?')),
                                  actions: [
                                    Center(
                                        child: TextButton(
                                            onPressed: () {
                                              Navigator.pop(context);
                                              Fluttertoast.showToast(
                                                msg: 'Downloading started....',
                                                toastLength: Toast.LENGTH_LONG,
                                                gravity:
                                                    ToastGravity.BOTTOM_LEFT,
                                                timeInSecForIosWeb: 1,
                                                backgroundColor: Colors.black,
                                                textColor: Colors.white,
                                                fontSize: 16.0,
                                              );

                                              flutterDownload.downloadMedia(
                                                  context, widget.webimageUrl);
                                            },
                                            child: Text(
                                              "Yes",
                                              style: TextStyle(
                                                  fontSize: 18,
                                                  color: Colors.blueAccent),
                                            ))),
                                    Center(
                                        child: TextButton(
                                            onPressed: () {
                                              Navigator.pop(context);
                                            },
                                            child: Text("No",
                                                style: TextStyle(
                                                    fontSize: 18,
                                                    color:
                                                        Colors.blueAccent)))),
                                  ],
                                );
                              });
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: BackButton(
                color: Colors.black,
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  ///for showing interstitial ads
  InterstitialAd? _interstitialAd;

  // TODO: replace this test ad unit with your own ad unit.
  final adUnitId = 'ca-app-pub-5494343373330413/6230053110';

  /// Loads an interstitial ad.
  void loadAd() {
    InterstitialAd.load(
        adUnitId: adUnitId,
        request: const AdRequest(),
        adLoadCallback: InterstitialAdLoadCallback(
          // Called when an ad is successfully received.
          onAdLoaded: (ad) {
            // Keep a reference to the ad so you can show it later.
            _interstitialAd = ad;
            setState(() {
              isLoadAd = true;
              ad.show();
            });
          },
          // Called when an ad request failed.
          onAdFailedToLoad: (LoadAdError error) {},
        ));
  }
}
