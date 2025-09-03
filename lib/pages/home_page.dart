import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/news_controller.dart';
import '../controllers/theme_controller.dart';
import '../widgets/news_card.dart';
import '../widgets/category_chips.dart';
import 'search_page.dart';
import 'favorites_page.dart';
import 'package:carousel_slider/carousel_slider.dart';
import '../pages/detail_page.dart';

class HomePage extends StatelessWidget {
  final NewsController newsController = Get.put(NewsController());
  final ThemeController themeController = Get.find<ThemeController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: SizedBox(
          height: 40,
          child: TextField(
            autofocus: false,
            readOnly: false,
            decoration: InputDecoration(
              hintText: "Search your News...",
              prefixIcon: Icon(Icons.search, color: Colors.grey[600]),
              filled: true,
              fillColor: Colors.grey[200],
              contentPadding: EdgeInsets.symmetric(horizontal: 20),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(30),
                borderSide: BorderSide.none,
              ),
            ),
            onTap: () => Get.to(() => SearchPage()),
            onSubmitted: (query) => newsController.searchNews(query),
          ),
        ),
      actions: [
        IconButton(
          icon: Icon(Icons.favorite),
          onPressed: () => Get.to(() => FavoritesPage()),
        ),
        Obx(() => IconButton(
              icon: Icon(
                themeController.isDarkMode.value
                    ? Icons.light_mode
                    : Icons.dark_mode,
              ),
              onPressed: () {
                themeController.toggleTheme();
              },
          )),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          
          // Category chips
          CategoryChips(),
          // News list

          Padding(
            padding: EdgeInsets.only(left: 16), // cuma kiri
            child: Text(
              'Hot News',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold
              ),
            ),
          ),
          SizedBox(height: 10),

          // Carousel berita
          Obx(() {
            if (newsController.articles.isEmpty) {
              return SizedBox(); // kosongin aja kalau ga ada berita
            }

            if (newsController.isLoading.value) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CircularProgressIndicator(),
                      SizedBox(height: 16),
                      Text('Loading your News...'),
                    ],
                  ),
                );
              }

            return CarouselSlider(
              options: CarouselOptions(
                height: 250,
                autoPlay: true,
                enlargeCenterPage: true,
                viewportFraction: 1,
              ),
              items: newsController.articles
                  .take(5) // ambil 5 berita teratas buat highlight
                  .map((article) {
                return GestureDetector(
                  onTap: () {
                    // buka detail berita
                    Get.to(() => DetailPage(article: article));
                  },
                  child: Container(
                    margin: EdgeInsets.symmetric(horizontal: 8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      image: DecorationImage(
                        image: NetworkImage(article.urlToImage ?? ''),
                        fit: BoxFit.cover,
                      ),
                    ),
                    child: Container(
                      alignment: Alignment.bottomLeft,
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        gradient: LinearGradient(
                          colors: [Colors.black54, Colors.transparent],
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                        ),
                      ),
                      child: Text(
                        article.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            );
          }),

          SizedBox(height: 20),

          Padding(
            padding: EdgeInsets.only(left: 16), // cuma kiri
            child: Text(
              'Recent News',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold
              ),
            ),
          ),
          // SizedBox(height: 10),

          Expanded(
            child: Obx(() {
              if (newsController.isLoading.value) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CircularProgressIndicator(),
                      SizedBox(height: 16),
                      Text('Loading your News...'),
                    ],
                  ),
                );
              }

              if (newsController.errorMessage.isNotEmpty) {
                return Center(
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.error_outline, size: 64, color: Colors.red),
                        SizedBox(height: 16),
                        Text(
                          newsController.errorMessage.value,
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 16),
                        ),
                        SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: () => newsController.refreshNews(),
                          child: Text('Try Again'),
                        ),
                      ],
                    ),
                  ),
                );
              }

              if (newsController.articles.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.article_outlined,
                        size: 64,
                        color: Colors.grey,
                      ),
                      SizedBox(height: 16),
                      Text(
                        'No News found',
                        style: TextStyle(fontSize: 16),
                      ),
                    ],
                  ),
                );
              }

              return RefreshIndicator(
                onRefresh: () async {
                  newsController.refreshNews();
                },
                child: ListView.builder(
                  padding: EdgeInsets.all(8),
                  itemCount: newsController.articles.length,
                  itemBuilder: (context, index) {
                    return NewsCard(article: newsController.articles[index]);
                  },
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}
