import 'package:flutter/material.dart';
import 'package:southsea_cinema/constants.dart';
import 'package:southsea_cinema/widgets/basket_button.dart';
import 'package:southsea_cinema/widgets/nav_drawer.dart';
import 'package:southsea_cinema/models/movie.dart';
import 'package:southsea_cinema/widgets/primary_button.dart';
import 'package:southsea_cinema/models/cart_item.dart';
import 'package:southsea_cinema/repositories/cart_repository.dart';
import 'package:southsea_cinema/widgets/settings_button.dart';

class MovieListing extends StatelessWidget {
  final Movie movie;

  const MovieListing({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(appTitle),
        actions: [BasketButton(), SettingsButton()],
        ),
      drawer: const NavDrawer(),
      body: Container(
        padding: EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("${movie.title} (${movie.age})",
                style: TextStyle(fontSize: 30)),
            SizedBox(
              height: 25,
            ),
            Image.asset(
              movie.posterPath,
              width: 80,
              height: 120,
              fit: BoxFit.cover,
            ),
            Text(
              "Southsea Cinema Room",
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(
              height: 10,
            ),
            Text("Thursday 27 Oct 2026, 20:00 - ends at 22:05"),
            SizedBox(
              height: 20,
            ),
            Text(
                "Please not that Discounts / Membership Benefits will be applied once you have selected your tickets"),
            SizedBox(
              height: 10,
            ),
            Text(movie.formattedPrice),
            SizedBox(
              height: 25,
            ),
            TicketOrderSystem(movie: movie)
          ],
        ),
      ),
    );
  }
}

class TicketOrderSystem extends StatefulWidget {
  final int maxTicketOrder;
  final Movie movie;

  const TicketOrderSystem({super.key, this.maxTicketOrder = 5, required this.movie});

  @override
  State<StatefulWidget> createState() {
    return _TicketOrderSystem();
  }
}

class _TicketOrderSystem extends State<TicketOrderSystem> {
  int ticketQuantity = 0;
  int totalTickets = 0;
  int _quantity = 1;
  String _confirmationMessage = '';


  

  @override
  Widget build(BuildContext context) {
    return Container(
        padding: EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                DropdownButton<int>(
                value: _quantity,
                items: [1, 2, 3, 4, 5].map((int quantity) {
                  return DropdownMenuItem<int>(
                    value: quantity,
                    child: Text('$quantity'),
                  );
                }).toList(),
                onChanged: (int? newValue) {
                  setState(() {
                    _quantity = newValue!;
                  });
                },
              ),
                SizedBox(
                  width: 10,
                ),
                Text('test')
              ],
            ),
            SizedBox(
              height: 20,
            ),
            PrimaryButton(label: 'ORDER TICKET(S)', onPressed: _addToBasket),
            Text("Total tickets sold: $totalTickets")
          ],
        ));
  }

  // void _orderTickets() {
  //   if (ticketQuantity <= widget.maxTicketOrder) {
  //     setState(() {
  //       totalTickets += ticketQuantity;
  //     });
  //   }
  // }

  void _addToBasket() {
  if (_quantity > 0) {
    final CartItem item = CartItem(
      movie: widget.movie,
      quantity: _quantity,
    );

    CartRepository.instance.addItem(item);

    setState(() {
      _confirmationMessage =
          'Added $_quantity ${widget.movie.title} to basket';
    });
  } else {
    setState(() {
      _confirmationMessage = 'Please select at least 1 ticket';
    });
  }
}
}
