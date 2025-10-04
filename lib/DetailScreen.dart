import 'package:flutter/material.dart';
import 'package:flutter_application_6/HomeScreen.dart';

enum _check{
  extra,
  soy,
  milk,
  none

}

class DetailScreen extends StatefulWidget {
  const DetailScreen({super.key});

  @override
  State<DetailScreen> createState() {
    return DetailApp();
  }
}

class DetailApp extends State<DetailScreen> {

  _check optioncheck = _check.none;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: ListView(
      children: [
        Container(
          height: 220,
          width: double.infinity,
          decoration: BoxDecoration(
              image: DecorationImage(
            fit: BoxFit.cover,
            image: AssetImage("assets/images/Latte.png"),
          )),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                margin: EdgeInsets.only(top: 3, right: 3),
                child: Builder(
                  builder: (context) {
                    return IconButton(
                        onPressed: () {

                          Navigator.pop(context,MaterialPageRoute(builder:(context){return HomeScreen();}));

                        },
                        icon: Icon(
                          Icons.arrow_back,
                          size: 24,
                          color: Colors.white,
                        ));
                  }
                ),
              ),
              Container(
                margin: EdgeInsets.only(top: 3, right: 3),
                child: IconButton(
                    onPressed: () {},
                    icon: Icon(
                      Icons.favorite_border_outlined,
                      size: 24,
                      color: Colors.white,
                    )),
              ),
            ],
          ),
        ),
        Container(
          padding: EdgeInsets.only(top: 13, left: 8, right: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                child: Text(
                  "Espresso Shot",
                  style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white),
                ),
              ),
              Container(
                padding: EdgeInsets.only(right: 12),
                child: Row(
                  children: [
                    Icon(
                      Icons.star,
                      color: Colors.orange,
                    ),
                    SizedBox(
                      width: 4,
                    ),
                    Text(
                      "4.5",
                      style: TextStyle(color: Colors.white),
                    )
                  ],
                ),
              )
            ],
          ),
        ),
        Container(
          margin: EdgeInsets.only(top: 10, left: 8),
          child: Text(
            "Espresso",
            style: TextStyle(color: Colors.orange),
          ),
        ),
        Container(
          margin: EdgeInsets.only(top: 15, left: 8),
          child: Text(
            "Description",
            style: TextStyle(
                color: Colors.white, fontWeight: FontWeight.w500, fontSize: 26),
          ),
        ),
        Container(
          margin: EdgeInsets.only(top: 7, left: 8, right: 8),
          child: Text(
            "It is a long established fact that a reader will be distracted by the readable content of a page when looking at its layout. The point of using Lorem Ipsum is that it has a more-or-less normal distribution of letters, as opposed to using 'Content here, content here'",
            style: TextStyle(color: Colors.white),
          ),
        ),
        Container(
          margin: EdgeInsets.only(top: 10, left: 8),
          child: Text(
            "Size",
            style: TextStyle(
                color: Colors.white, fontSize: 24, fontWeight: FontWeight.w500),
          ),
        ),
        Container(
          margin: EdgeInsets.only(top: 8, left: 4),
          child: Row(
            children: [
              Container(
                height: 45,
                width: 45,
                decoration: BoxDecoration(
                    color: Colors.orange,
                    borderRadius: BorderRadius.circular(10)),
                child: Center(
                  child: Text(
                    "S",
                    style: TextStyle(
                        fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                ),
              ),
              Container(
                margin: EdgeInsets.only(right: 8, left: 8),
                height: 45,
                width: 45,
                decoration: BoxDecoration(
                    color: Colors.black26,
                    borderRadius: BorderRadius.circular(10)),
                child: Center(
                  child: Text(
                    "M",
                    style: TextStyle(
                        fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                ),
              ),
              Container(
                height: 45,
                width: 45,
                decoration: BoxDecoration(
                    color: Colors.black12,
                    borderRadius: BorderRadius.circular(10)),
                child: Center(
                  child: Text(
                    "L",
                    style: TextStyle(
                        fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                ),
              )
            ],
          ),
        ),
        Container(
          margin: EdgeInsets.only(top: 20, left: 8),
          child: Text(
            "Customization",
            style: TextStyle(
                fontWeight: FontWeight.bold, color: Colors.white, fontSize: 24),
          ),
        ),
        Container(
          margin:EdgeInsets.only(left:5,right:5,top:5,bottom:5),

           decoration:BoxDecoration(
                  border:Border.all(width:2,color: _check.soy == optioncheck ?Colors.orange : Colors.white),
                ),
          child: Row(
            mainAxisAlignment:MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding:EdgeInsets.only(top:10,bottom:10,left:10,right:10),
                margin:EdgeInsets.only(right:10,left:10),
               
                child: Text(
                  "Extra Shot",
                  style: TextStyle(color: Colors.white),
                ),
              ),
              Container(
                  child: Row(
                children: [
                  Text(
                    "\$1.00",
                    style: TextStyle(color: Colors.orange),
                  ),
                  Radio(activeColor:Colors.orange, value:_check.soy, groupValue:optioncheck, onChanged:(val){
                    setState(() {
                      optioncheck = _check.soy;
                    });
                  })
                ],
              )),
            ],
          ),
        ),

         Container(
             margin:EdgeInsets.only(left:5,right:5,top:5,bottom:5),

           decoration:BoxDecoration(
                  border:Border.all(width:2,color: _check.extra == optioncheck ?Colors.orange : Colors.white),
                ),
          child: Row(
            mainAxisAlignment:MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding:EdgeInsets.only(top:10,bottom:10,left:10,right:10),
                margin:EdgeInsets.only(right:10,left:10),
                child: Text(
                  "Soy Milk",
                  style: TextStyle(color: Colors.white),
                ),
              ),
              Container(
                  child: Row(
                children: [
                  Text(
                    "\$1.00",
                    style: TextStyle(color: Colors.orange),
                  ),
                  Radio(activeColor:Colors.orange, value:_check.extra, groupValue:optioncheck, onChanged:(val){
                    setState(() {
                      optioncheck = _check.extra;
                    });
                  })
                ],
              )),
            ],
          ),
        ),
         Container(
              margin:EdgeInsets.only(left:5,right:5,top:5,bottom:5),

           decoration:BoxDecoration(
                border:Border.all(width:2,color: _check.milk == optioncheck ?Colors.orange : Colors.white),
                ),
          
          child: Row(
            mainAxisAlignment:MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding:EdgeInsets.only(top:10,bottom:10,left:10,right:10),
                margin:EdgeInsets.only(right:10,left:10),
                child: Text(
                  "Vanilla Syrup",
                  style: TextStyle(color: Colors.white),
                ),
              ),
              Container(
                  child: Row(
                children: [
                  Text(
                    "\$1.00",
                    style: TextStyle(color: Colors.orange),
                  ),
                  Radio(activeColor:Colors.orange, value:_check.milk, groupValue:optioncheck, onChanged:(val){
                    setState(() {
                      optioncheck = _check.milk;
                    });
                  })
                ],
              )),
            ],
          ),
        )

      ],
    ),

    bottomNavigationBar:BottomAppBar(
      height:73,
      color:Colors.black26,

      child:Row(
        mainAxisAlignment:MainAxisAlignment.spaceBetween,
        children: [

          Container(

            child:Column(
              crossAxisAlignment:CrossAxisAlignment.start,

              children: [

                Text("Total Price",style:TextStyle(color:Colors.white),),
                Text(" \$35",style:TextStyle(color:Colors.orange,fontSize:20,fontWeight:FontWeight.bold),)
              ],
            ),
          ),

          Container(

            height:50,
            width:150,
            margin:EdgeInsets.only(right:10),
            child:ElevatedButton(onPressed:(){},style:ElevatedButton.styleFrom(
              backgroundColor:Colors.orange,
              shape:RoundedRectangleBorder(borderRadius:BorderRadius.circular(10))
            ), child:Text("Add to Cart",style:TextStyle(color:Colors.white),),),

          )
        ],
      ),


    ),
    );
  }
}
