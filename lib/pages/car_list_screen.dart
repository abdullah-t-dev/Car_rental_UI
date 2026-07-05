import 'package:car_rent/models/car_model.dart';
import 'package:car_rent/widgets/car_card.dart';
import 'package:flutter/material.dart';

class CarListScreen extends StatelessWidget {
  final List<Car> cars = [
    Car(model: 'Fortuner', distance: 870, fuelCapacity: 50, priceperhour: 45),
    Car(model: 'Fortuner', distance: 870, fuelCapacity: 50, priceperhour: 45),
    Car(model: 'Fortuner', distance: 870, fuelCapacity: 50, priceperhour: 45),
  ];
  CarListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Choose your car'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      body: ListView.builder(
        itemCount: cars.length,
        itemBuilder: (context, index) {
          return CarCard(car: cars[index]);
        },
      ),
    );
  }
}
