import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:grabber/core/constants/colors.dart';
import 'package:grabber/model/home_model.dart';
import 'package:grabber/views/widgets/carditem.dart';
class Home extends StatefulWidget {
 const  Home({super.key});


  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
List<String>items=[
  "assets/banners/Property 1=Default (1).png",
  "assets/banners/Property 1=Variant2 (1).png",
  "assets/banners/Property 1=Variant3 (1).png"
];
List<CategoryModel>Category=[
  CategoryModel(
    name:"Fruits" ,
    image: "assets/categories/fruits.png"
    ),
  CategoryModel(
    name:"Milk & egg" ,
    image: "assets/categories/egg.png"
    ),
  CategoryModel(
    name:"Beverages" ,
    image: "assets/categories/beverages.png"
    ),
  CategoryModel(
    name:"Laundry" ,
    image: "assets/categories/landry.png"
    ),
  CategoryModel(
    name:"Vegetables" ,
    image: "assets/categories/vegetables.png"
    )
];

List<ProductModel>Product=[
  ProductModel(
    price: "3.99", 
    rate: "4.8", 
    rateCount: "287", 
    name: "Banana", 
    image: "assets/fruits/banana.png"
    ),
    ProductModel(
      price: "2.99", 
      rate: "4.8", 
      rateCount: "287", 
      name: "Pepper", 
      image: "assets/fruits/papper.png"
    ),
    ProductModel(
      price: "3.99", 
      rate: "4.8 ", 
      rateCount: "287", 
      name: "Orange", 
      image: "assets/fruits/orange.png"
    ),
    
];


  List basketlist=[];
  void toggelsellection(ProductModel product){
    setState(() {
      if(basketlist.contains(product)){
        basketlist.remove(product);
      }else{
        basketlist.add(product);
      }
    });
  }
  bool isSelected(ProductModel product)=>basketlist.contains(product);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Image.asset('assets/icons/motor.png',height: 18.5),
            SizedBox(width: 10,),
            Text("61 Hopper street..",style: TextStyle(fontSize: 19),),
            SizedBox(width: 10,),
            Icon(Icons.keyboard_arrow_down,size: 32,),
            Spacer(),
            Image.asset('assets/icons/basket.png',height: 18.5,)
          ],
        ),
      ),
      body: Column(
        children: [
          CarouselSlider.builder(
            itemCount: items.length,
            itemBuilder: (BuildContext context, int itemIndex, int pageViewIndex) =>
              Container(
                child: Image.asset(items[itemIndex],),
              ),options: CarouselOptions(
                height: 170,
                aspectRatio: 1,
                viewportFraction: 0.6,
                autoPlay: true,
                autoPlayAnimationDuration: Duration(milliseconds: 800),
                autoPlayInterval: Duration(seconds: 2),
                enlargeCenterPage: true,
                autoPlayCurve: Curves.fastOutSlowIn,
              ),
          ),
          SizedBox(
            height: 10,
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: 
                List.generate(Category.length, (index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 5.0),
                    child: Column(
                      children: [
                        Container(
                          height: 60,
                          width: 60,
                          decoration: BoxDecoration(
                            color: Colors.grey.shade200,
                            borderRadius: BorderRadius.circular(50)
                          ),child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Image.asset(Category[index].image,width: 60,),
                          ),
                        ),
                        Text(Category[index].name,style: TextStyle(fontWeight: FontWeight.bold),)
                      ],
                    ),
                  );
                },)
              ,
            ),
          )
          ,SizedBox(
            height: 20,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
              Text("Fruits",style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 20),
                ),
              Text("See all",style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 17,
                color: AppColors.primary,
                ),
              ),
            ],),
          ),
          SizedBox(
            height: 20,
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Row(
                children: List.generate(Product.length, (index) {
                  final item=Product[index];
                  return Carditem(
                    image: item.image, 
                    name: item.name, 
                    rate: item.rate, 
                    rateCount: item.rateCount, 
                    price: item.price, 
                    ontap: () { toggelsellection(item);},
                    icon:isSelected(item)?Icon(Icons.remove):Icon(Icons.add),
                    );
                },),
              ),
            ),
          ),
          Spacer(),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15.0),
            child: Container(
              height: 70,
              width: double.infinity,
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(7)
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    SizedBox(
                      width: 165,
                      child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: basketlist.length,
                  reverse: true,
                  itemBuilder:(context, index) {
                    return Padding(
                      padding: const EdgeInsets.only(left: 4.0),
                      child: Container(
                        height: 50,
                        width: 50,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle
                        ),child:Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Image.asset(basketlist[index].image),
                        ) ,
                      ),
                    );
                  } ,
                
                ),
                ),
                SizedBox(
                  width: 10,
                ),
                Container(
                  width: 2,
                  height: 40,
                  color: Colors.white,
                ),
                SizedBox(
                  width: 10,
                ),
                
                Text("View Basket",style: TextStyle(
                  color: Colors.white,
                  fontSize: 17,
                  fontWeight: FontWeight.bold
                ),),
                SizedBox(
                  width: 10,
                ),
                Badge(
                  backgroundColor: Colors.red,
                  label: Text("${basketlist.length}"),
                  child: Image.asset("assets/icons/Vector (1).png",height: 17,))
                ],
                ),
              )
              
          ),
          ),
          SizedBox(
            height: 60,
          )
        ],
      ),
    );
  }
}