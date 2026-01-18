// ignore_for_file: use_build_context_synchronously

import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:tentwentytask/core/widgets/custom_button_widget.dart';



class ConnectivityService {

  late StreamSubscription<List<ConnectivityResult>> subscription;
  static final Connectivity _connectivity = Connectivity();
  bool? dialogShowed = false;

  Future<void> checkConnectivity({context}) async{
    subscription = Connectivity().onConnectivityChanged.listen((List<ConnectivityResult> result) {
      if (result.contains(ConnectivityResult.none)) {
        _showNoInternetDialog(context);
      }
      else{
        if(dialogShowed!){
          _checkConnectivityAndShowPopup(context);
        }
      }
    });
  }

  void _showNoInternetDialog(BuildContext context) {
    // Show the dialog
    dialogShowed = true;
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Theme.of(context).colorScheme.surface,
          shadowColor: Colors.red,
          title: Text(
            'No Internet',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: Colors.red,
              fontWeight: FontWeight.bold,
            ),
          ),
          content: Text(
            'Please check your internet connection.',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          actions: [
            CustomButtonWidget(
              title: 'Retry',
              isLoading : false,
              onTap: () {
                _checkConnectivityAndShowPopup(context);
              },
            ),
          ],
        );
      },
    );
  }

  Future<void> _checkConnectivityAndShowPopup(BuildContext context) async {
    if (await ConnectivityService.isConnected()) {
      dialogShowed = false;
      context.pop();
    }
  }

  static Future<bool> isConnected() async {
    final result = await _connectivity.checkConnectivity();
    return !result.contains(ConnectivityResult.none);
  }
}
