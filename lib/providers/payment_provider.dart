import 'package:flutter/material.dart';
import '../models/payment_model.dart';
import '../services/payment_service.dart';
import '../services/notification_service.dart';

class PaymentProvider extends ChangeNotifier{
  final PaymentService service=PaymentService();
  final NotificationService notification=NotificationService();

  List<PaymentModel> _payments=[];
  List<PaymentModel> get payments=>_payments;

  void listenPayments(String userId){
    service.getPayments(userId).listen((data){
      _payments=data;
      notifyListeners();
    });
  }

  Future<void> addPayment(PaymentModel payment)async{
    await service.addPayment(payment);
    await notification.paymentNotification();
    notifyListeners();
  }

  Future<void> updatePayment(String id,String status)async{
    await service.updatePaymentStatus(id,status);
    notifyListeners();
  }

  Future<void> updateStatus(String id,String status)async{
    await service.updatePaymentStatus(id,status);
    notifyListeners();
  }
}