import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nuevo/bloc/confirmation_bloc.dart';
import 'package:nuevo/bloc/confirmation_event.dart';
import 'package:nuevo/bloc/confirmation_state.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AppointmentDetailPage extends StatefulWidget {
  final String userId;
  final String appointmentId;

  const AppointmentDetailPage({
    super.key,
    required this.userId,
    required this.appointmentId,
  });

  @override
  State<AppointmentDetailPage> createState() => _AppointmentDetailPageState();
}

class _AppointmentDetailPageState extends State<AppointmentDetailPage> {
  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
