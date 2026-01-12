import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:hungry/shared/custom_button.dart';
import 'package:hungry/shared/custom_text.dart';
import '../../checkout/views/checkOut_view.dart';
import '../widgets/cart_item.dart';

class CartView extends StatefulWidget {
  const CartView({super.key});

  @override
  State<CartView> createState() => _CartViewState();
}

class _CartViewState extends State<CartView> {
late List<int>quantities;
final int itemCount=20;
void initState(){
    super.initState();
quantities=List.generate(20, (_)=>1);

}
  void onAdd(int index){
    setState(() {

      quantities[index]++;
    });
}
  void onMin(int index){
    setState(() {
      if (quantities[index]>1){quantities[index]--;}

    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        scrolledUnderElevation:0 ,
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'My Cart',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),


      body: SafeArea(
        child:
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18.0),
          child: Column(
            children: [

              Expanded(
                child: ListView.separated(
                  physics: const BouncingScrollPhysics(),
                  itemCount: itemCount,
                  separatorBuilder: (_, __) => const Gap(12),
                  itemBuilder: (context, index) {
                    return CartItem(
                      image: 'assets/home/cheeseBurger.png',
                      text: 'Hamburger',
                      desc: 'Veggie Burger',
                      num: quantities[index],
                      onAdd:(){
                        onAdd(index);
                      } ,
                      onMin: (){
                        onMin(index);
                      },
                    );
                  },
                ),
              ),

              const Gap(20),


              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.08),
                      blurRadius: 8,
                      offset: const Offset(0, -2),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        CustomText(text: 'Total', size: 20),
                        CustomText(text: '\$18', size: 27),
                      ],
                    ),
                    CustomButton(
                      text: 'Checkout',
                      onTap: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context)=>CheckoutView()));
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
