import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/crypto_provider.dart';

class CurrencySelector extends StatelessWidget {
  const CurrencySelector({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<CryptoProvider>(
      builder: (context, provider, child) {
        return PopupMenuButton<String>(
          icon: const Icon(Icons.attach_money),
          onSelected: (currency) {
            provider.changeCurrency(currency);
          },
          itemBuilder: (context) {
            return provider.currencies.map((currency) {
              return PopupMenuItem<String>(
                value: currency,
                child: Row(
                  children: [
                    Text(currency.toUpperCase()),
                    if (currency == provider.selectedCurrency)
                      const Icon(Icons.check, color: Colors.green),
                  ],
                ),
              );
            }).toList();
          },
        );
      },
    );
  }
}