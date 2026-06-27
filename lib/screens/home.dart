import 'package:flutter/material.dart';
import 'package:novaflix/models/popular_on_netflix.dart';
import 'package:novaflix/models/trending_now.dart';
// import 'package:novaflix/screens/detail.dart';
import 'package:novaflix/shared/movieCard.dart';
import 'package:novaflix/shared/trendingCard.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final List<Trendingcard> _trends = [
    Trendingcard(
      trend: TrendingNow(name: 'TITAN', owner: 'nva', color: Colors.purple),
    ),
    Trendingcard(
      trend: TrendingNow(name: 'IZNA', owner: 'nva', color: Colors.blueGrey),
    ),
    Trendingcard(
      trend: TrendingNow(name: 'MEOVV', owner: 'inh', color: Colors.blue),
    ),
    Trendingcard(
      trend: TrendingNow(
        name: 'MINF',
        owner: 'inh',
        color: Colors.orangeAccent,
      ),
    ),
  ];

  final List<PopularOnNetflix> _popular = [
    PopularOnNetflix(name: 'Stranger Things', color: Colors.amber, owner: 'neen', path: "assets/images/st1.png", dpath: "assets/images/st.png"),
    PopularOnNetflix(name: 'shades', color: Colors.pink, owner: 'runch', path: "assets/images/sq3.png", dpath: "assets/images/st.png"),
    PopularOnNetflix(name: 'water', color: Colors.blueAccent, owner: 'lada', path: "assets/images/sq4.png", dpath: "assets/images/st.png"),
    PopularOnNetflix(name: 'air', color: Colors.white, owner: 'fb', path: "assets/images/sq5.jpg", dpath: "assets/images/st.png"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text(
          'NOVAFLIX',
          style: TextStyle(
            color: Colors.red,
            fontSize: 24,
            fontWeight: FontWeight(800),
          ),
        ),
        centerTitle: false,
        actions: [
          Icon(Icons.search, color: Colors.white),
          SizedBox(width: 15),
          // TODO: CLICK TO GO TO PROFILE
          CircleAvatar(
            backgroundColor: const Color.fromARGB(255, 139, 104, 201),
            child: Icon(Icons.face_2, color: Colors.white),
          ),
        ],
      ),
      body: ListView(children: [listview(trends: _trends, popular: _popular,)]),
    );
  }
}

class listview extends StatelessWidget {
  const listview({super.key, required List<Trendingcard> trends, required List<PopularOnNetflix> popular})
    : _trends = trends, _popular = popular;

  final List<Trendingcard> _trends;
  final List<PopularOnNetflix> _popular;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadiusGeometry.circular(10),
          child: Container(
            height: 250,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/sq9.jpg'),
                fit: BoxFit.cover,
              ),
            ),
            //child: Text('data'),
          ),
        ),
        SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 15),
              child: Text(
                'Trending Now',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 8),
        Container(
          padding: EdgeInsets.only(left: 15),
          height: 140,
          // color: Colors.white,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: _trends.length,
            separatorBuilder: (context, index) {
              return SizedBox(width: 10);
            },
            itemBuilder: (context, index) {
              return _trends[index];
            },
          ),
        ),
        SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 15),
              child: Text(
                'Popular on NovaFlix',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
        Container(
          padding: EdgeInsets.only(left: 15),
          height: 140,
          // color: Colors.white,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: _popular.length,
            separatorBuilder: (context, index) {
              return SizedBox(width: 10);
            },
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: () {
                  // Navigator.push(
                  //   context, MaterialPageRoute(
                  //     builder: (context) => MovieDetail(movie: _popular[index])
                  //   )
                  // );
                  Navigator.pushNamed(context, '/detail', arguments: {
                    "name": _popular[index].name,
                    "dpath" : _popular[index].dpath
                    }
                  );
                },
                child: Moviecard(movie: _popular[index])
              );
            },
          ),
        ),
      ],
    );
  }
}
