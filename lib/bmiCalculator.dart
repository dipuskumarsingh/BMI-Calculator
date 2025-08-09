
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main(){
  runApp(bmi());
}

class bmi extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: BMIHomeScreen(),
    );
  }
}

class BMIHomeScreen extends StatefulWidget{
  @override
  State<BMIHomeScreen> createState() => _BMIHomeScreenState();
}

class _BMIHomeScreenState extends State<BMIHomeScreen> {
  TextEditingController ageController = TextEditingController();

  TextEditingController HeightController = TextEditingController();

  TextEditingController WeightController = TextEditingController();

  /// global value declared
  num totalResult = 0.0;
  int newAge = 0;
  String healthStatus = "Healthy";
  Color fontColor = Colors.green;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        margin: EdgeInsets.only(top: 40),
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage('Assets/images/body.png'),fit: BoxFit.cover, opacity: 0.2,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Container(
              width: 293,
              height: 262,
              decoration: BoxDecoration(
                image: DecorationImage(image: AssetImage("Assets/images/hearIcn.png")),
              ),
              child:Center(child: Text("${totalResult.toStringAsFixed(2)}", style: TextStyle(color: Colors.orange.shade500,fontSize: 50,fontWeight: FontWeight.w900),)),
            ),
            Text('Age: $newAge', style: TextStyle(fontSize: 22,fontWeight: FontWeight.w500,letterSpacing: 3),),
            Text("$healthStatus", style: TextStyle(color: fontColor,fontSize: 40,fontWeight: FontWeight.w500,letterSpacing: 3),),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(
                  children: [
                    Text("Male",style: TextStyle(fontSize: 30,fontWeight: FontWeight.w400),),
                    Icon(Icons.male_outlined,size: 60,),
                  ],
                ),
                Column(
                  children: [
                    Text("Female",style: TextStyle(fontSize: 30,fontWeight: FontWeight.w400),),
                    Icon(Icons.female_outlined,size: 60,),
                  ],
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(
                  children: [
                    Text("Age",style: TextStyle(fontSize: 22,fontWeight: FontWeight.w500,color: Colors.grey.shade700),),
                    SizedBox(height: 7,),
                    Container(
                      width: 100,
                      height: 50,
                      child: TextField(
                        controller: ageController,style: TextStyle(fontSize: 22),
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          contentPadding: EdgeInsets.symmetric(horizontal: 25),
                          hintText: 'Age',
                          hintStyle: TextStyle(fontSize: 22,color: Colors.grey.shade500,fontWeight: FontWeight.bold),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(width: 3,color: Colors.grey),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(width: 3,color: Colors.blue),
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Container(
                  width: 3,
                  height: 70,
                  color: Colors.grey.shade400,
                ),
                Column(
                  children: [
                    Text("Height",style: TextStyle(fontSize: 22,fontWeight: FontWeight.w500,color: Colors.grey.shade700),),
                    SizedBox(height: 7,),
                    Container(
                      width: 100,
                      height: 50,
                      child: TextField(
                        controller: HeightController,style: TextStyle(fontSize: 22),
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          contentPadding: EdgeInsets.symmetric(horizontal: 10),
                          hintText: 'Inches',
                          hintStyle: TextStyle(fontSize: 22,color: Colors.grey.shade500,fontWeight: FontWeight.bold),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(width: 3,color: Colors.grey),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(width: 3,color: Colors.blue),
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Container(
                  width: 3,
                  height: 70,
                  color: Colors.grey.shade400,
                ),
                Column(
                  children: [
                    Text("Weight",style: TextStyle(fontSize: 22,fontWeight: FontWeight.w500,color: Colors.grey.shade700),),
                    SizedBox(height: 7,),
                    Container(
                      width: 100,
                      height: 50,
                      child: TextField(
                        controller: WeightController,style: TextStyle(fontSize: 22),
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          contentPadding: EdgeInsets.symmetric(horizontal: 20),
                          hintText: 'KGS',
                          hintStyle: TextStyle(fontSize: 22,color: Colors.grey.shade500,fontWeight: FontWeight.bold),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(width: 3,color: Colors.grey),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(width: 3,color: Colors.blue),
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            InkWell(
              onTap: (){
                int age = int.parse(ageController.text.toString());
                num HeightInches = num.parse(HeightController.text.toString());
                int WeightKgs = int.parse(WeightController.text.toString());
                num totalCM = HeightInches * 2.54;
                num HeightM = totalCM/100;
                  num bmi = WeightKgs/(HeightM * HeightM);
                  totalResult = bmi;
                  newAge = age;


                  /// Condition line
                if(bmi >= 25){
                  healthStatus = "Overweight";
                  fontColor = Colors.red;
                }else if(bmi <=  18){
                  healthStatus = "Underweight";
                  fontColor = Colors.orange;
                }else{
                  healthStatus = "Healthy";
                  fontColor = Colors.green;
                }
                setState(() {

                });
              },
              child: Container(
                width: double.infinity,
                height: 70,
                color: Colors.deepPurple,
                child: Center(child: Text("Calculate BMI",style: TextStyle(fontSize: 35,fontWeight: FontWeight.w600,letterSpacing: 2,color: Colors.white),)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}