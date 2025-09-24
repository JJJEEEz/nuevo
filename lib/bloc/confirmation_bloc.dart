import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nuevo/bloc/confirmation_event.dart';
import 'package:nuevo/bloc/confirmation_state.dart';

class ConfirmationBloc extends Bloc<ConfirmationEvent, ConfirmationState> {
  ConfirmationBloc() : super(ConfirmationInitial()) {
    on<SendConfirmation>((event, emit) async {
      emit(ConfirmationSending());

      await FirebaseFirestore.instance.collection('confirmations').add({
        'userId': event.userId,
        'appointmentId': event.appointmentId,
        'timestamp': FieldValue.serverTimestamp(),
      });

      emit(ConfirmationSent());
    });
  }
}
