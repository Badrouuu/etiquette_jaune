import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  String? selectedValue = 'Tous';
  String? selectedShopTypeValue = 'Tous les magasins';
  List<DropdownMenuItem<String>> items = [
    DropdownMenuItem(value: 'Poisson', child: Text('Poisson')),
    DropdownMenuItem(value: 'Laitier', child: Text('Laitier')),
    DropdownMenuItem(value: 'Viennoiserie', child: Text('Viennoiserie')),
    DropdownMenuItem(value:'Tous', child: Text('Tous'))
  ];
  List<DropdownMenuItem<String>> shopTypes = [
    DropdownMenuItem(value: 'Boulangerie', child: Text('Boulangeries')),
    DropdownMenuItem(value: 'Traiteur', child: Text('Traiteur')),
    DropdownMenuItem(value: 'Poissonerie', child: Text('Poissonerie')),
    DropdownMenuItem(value:'Tous les magasins', child: Text('Tous les magasins'))
  ];
  
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: Appbarcreation(),
      body: Column(
        children: [
          Container(
            margin: EdgeInsets.only(top: 60, left: 20, right: 350),
            decoration: BoxDecoration(
              boxShadow: [BoxShadow(
                // ignore: deprecated_member_use
                color: Colors.grey.withOpacity(0.5),
                spreadRadius: 2,
                blurRadius: 5,
                offset: Offset(0, 3), // changes position of shadow
              )]
            ),
            child: Row(
              children: [ 
                Expanded(
                  child: TextField(
                    decoration:InputDecoration(
                      filled: true,
                      fillColor: Colors.grey[200],
                      hintText: 'Rechercher un produit ',
                      prefixIcon: Icon(Icons.search, color: Colors.grey[700]),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide.none,
                      )
                    ),
                  ),
                ),DropdownButton(
                  items: items,
                   onChanged:(newvalue){
                     setState(() {
                       selectedValue = newvalue;
                     });
                   },
                   value: selectedValue,
                   ),
                    DropdownButton(
                      items: shopTypes,
                      onChanged:(newshopvalue){
                        setState(() {
                          selectedShopTypeValue = newshopvalue;
                        });
                      },
                      value: selectedShopTypeValue,
                      )
              ],
            ),
          )
          ],
      ),
    );
  }

  AppBar Appbarcreation() {
    return AppBar(
      title:  Text('Étiquette Jaune', style: TextStyle(
        color: Colors.black,
        fontSize: 18,
        fontWeight: FontWeight.bold 
        )
        ),
      backgroundColor: Colors.yellow,
      centerTitle: true,

      leading: GestureDetector(
        onTap: () {
          print("Menu cliqué");
          // Action à effectuer lors du clic sur l'icône du menu
        },
        child: Container(
          margin: EdgeInsets.all(10),
          alignment: Alignment.center,
            decoration: BoxDecoration(
               color: Colors.blueGrey,
              borderRadius: BorderRadius.circular(8)
        ),
        child: Icon(
          Icons.menu,
           color: Colors.black
           )
                )
                ),
      actions: [
        GestureDetector(
          onTap: () {
            print("Panier cliqué");
            // Action à effectuer lors du clic sur l'icône du panier
          },
          child: Container(
            margin: EdgeInsets.all(10),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: Colors.blueGrey,
              borderRadius: BorderRadius.circular(8)
            ),
            child: Icon(
              Icons.shopping_cart,
              color: Colors.black,
              )
          )
    )],
    );
  }
}