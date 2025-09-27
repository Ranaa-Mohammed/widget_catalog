import 'package:flutter/material.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          leading: Builder(builder: (context) => IconButton(
            onPressed: (){
              Scaffold.of(context).openDrawer();
            },
            icon: Icon(Icons.menu),
          )),
        ),
       body: Padding(
         padding: const EdgeInsets.all(8.0),
         child: Column(
           children: [
             // لو عايزه احجز مكان لحاجه لسه متعملهاش implemen مثلا
             Placeholder(
               color: Colors.teal,
               fallbackHeight: 100,
               fallbackWidth: 50,
               strokeWidth: 5,
             ),
              SizedBox(height: 10,),
              TextFormField(
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  prefixIcon: Icon(Icons.person),
                 // hintText: 'Name',
                  labelText: 'Name',
                  hintStyle: TextStyle(
                       color: Colors.grey,
                  ),

                ),
                validator: (value) {

                },
                keyboardType: TextInputType.text,
              ),

           ],
         ),
       ),
        // زي اسكرينه تانيه بخصائص جديده من الجنب
        drawer: Drawer(
         child: DrawerHeader(child: Text('Rana')),
        ),
      ),
    );
  }
}
