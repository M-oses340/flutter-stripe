import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:provider/provider.dart';
import 'package:stripe_integration/providers/cart_provider.dart';
import 'package:stripe_integration/screens/home_screen.dart';

String publsihable_key = "";

String secret_key = "";

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  Stripe.publishableKey = publsihable_key;
  Stripe.instance.applySettings();

  runApp(const ShoppingCartApp());
}

class ShoppingCartApp extends StatelessWidget {
  const ShoppingCartApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => CartProvider(),
      child: const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: HomeScreen(),
      ),
    );
  }
}
