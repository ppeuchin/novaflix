import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
// import 'package:novaflix/models/popular_on_netflix.dart';

class MovieDetail extends StatelessWidget {
  const MovieDetail({super.key});

  // final dynamic movie;
  // final dynamic movie = ModalRoute.of(context)!.settings.arguments;
  // Map data = {};

  @override
  Widget build(BuildContext context) {
    Map data = ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: Colors.black,
        body: ListView(
          // padding: EdgeInsets.zero,
          children: [
            Stack(
              // clipBehavior: Clip.none,
              alignment: AlignmentGeometry.center,
              children: [
                ClipRRect(
                  borderRadius: BorderRadiusGeometry.circular(5),
                  child: Container(
                    // margin: EdgeInsets.only(top: 0),
                    width: double.infinity,
                    height: 250,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage(data["dpath"]),
                        fit: BoxFit.cover
                      ),
                      color: Colors.indigo,
                    ),
                  ),
                ),
                Positioned(
                  top: 0,
                  left: 0,
                  child: IconButton(
                    onPressed: (){
                      Navigator.pop(context);
                    }, 
                    icon: Icon(
                      Icons.arrow_back_outlined,
                      color: Colors.white,
                      size: 20,
                    )
                  )
                ),
                // Text(
                //   data["name"],
                //   style: TextStyle(
                //     color: Colors.white,
                //     fontWeight: FontWeight.w700,
                //     fontSize: 45,
                //   ),
                // ),
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    width: double.infinity,
                    height: 50,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: AlignmentGeometry.bottomCenter,
                        end: AlignmentGeometry.topCenter,
                        colors: [
                          Colors.black.withOpacity(1),
                          Colors.black.withOpacity(0.9),
                          Colors.black.withOpacity(0.85),
                          Colors.black.withOpacity(0.75),
                          Colors.black.withOpacity(0.65),
                          Colors.black.withOpacity(0.4),
                          // Colors.black.withOpacity(0.3),
                          Colors.black.withOpacity(0.15),
                          Colors.transparent,
                        ],
                        // stops: const [0.0, 0.2, 0.4, 0.6, 0.8, 1.0]
                      )
                    ),
                  )
                )
              ],
            ),
            SizedBox(height: 10,),
            Padding(
              padding: const EdgeInsets.only(left: 20, right: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    data["name"],
                    style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.w600,
                      color: Colors.white
                    ),
                  ),
                  SizedBox(height: 8,),
                  Row(
                    children: [
                      Text(
                        '98% Match',
                        style: TextStyle(
                          color: Colors.greenAccent,
                          fontWeight: FontWeight.w500
                        ),
                      ),
                      SizedBox(width: 5,),
                      Text(
                        '2025',
                        style: subtext(),
                      ),
                      dot(),
                      Text('TV-14', style: subtext(),),
                      dot(),
                      Text('1h 58m', style: subtext(),),
                      dot(),
                      Text('HD', style: subtext(),)
                    ],
                  ),
                  SizedBox(height: 10,),
                  SizedBox(
                    width: double.infinity,
                    child: TextButton.icon(onPressed: (){}, label: Text('Play'), icon: Icon(Icons.play_arrow_rounded),style: TextButton.styleFrom(
                      foregroundColor: Colors.black, backgroundColor: Colors.white,
                    ),),
                  ),
                  SizedBox(
                    width: double.infinity,
                    child: TextButton.icon(onPressed: (){}, label: Text('Download'), icon: Icon(Icons.download_rounded),style: TextButton.styleFrom(
                        foregroundColor: Colors.white, backgroundColor: const Color.fromARGB(255, 33, 33, 33)
                      ),),
                  ),
                  SizedBox(height: 10,),
                  Text("In 1980s Indiana, a group of young friends witness supernatural forces and secret government exploits. As they search for answers, the children unravel a series of extraordinary mysteries.",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w500
                  ),),
                  SizedBox(height: 15,),
                  Text('Cast: Winona Ryder, David Harbour, Finn Wolfhard', style: subtext(),),
                  Text('Genre: Drama, Fantasy, Sci-Fi', style: subtext(),),
                  SizedBox(height: 35,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      actionz('My list', Icons.add),
                      actionz('Rate', Icons.star_rounded),
                      actionz('Share', Icons.share_outlined)
                    ],
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Column actionz(String text, IconData icon) {
    return Column(
                      children: [
                        Icon(icon, color: Colors.white,),
                        SizedBox(height: 3,),
                        Text(text, style: TextStyle(color: Colors.white, fontWeight: FontWeight.w300),)
                      ],
                    );
  }

  SizedBox dot() {
    return SizedBox(
                width: 14,
                child: Icon(Icons.circle, size: 3,color: Colors.grey,)
              );
  }

  TextStyle subtext() {
    return TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w300
                );
  }
}
