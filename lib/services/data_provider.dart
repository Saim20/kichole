import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bkash/flutter_bkash.dart';
import 'package:kichole/models/event.dart';
import 'package:kichole/models/saved_payment.dart';
import 'package:kichole/models/user.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DataProvider with ChangeNotifier {
  FirebaseFirestore firestore = FirebaseFirestore.instance;
  SharedPreferences? prefs;

  // ! Bkash Live Credentials
  // BkashCredentials bkashCredentials = const BkashCredentials(
  //   username: '01329661013',
  //   password: 'uLv&4]&RA[e',
  //   appKey: 'pyIs5enuziuwtQL3jgwhFq8atc',
  //   appSecret: 'vVZIsEl3Glylh3JF6YAAlLlJ70lGdFwIjeS0Pq2BdC9YSTmxMIyA',
  //   isSandbox: false,
  // );

  // ? Bkash Sandbox Credentials
  BkashCredentials bkashCredentials = const BkashCredentials(
    username: '01770618567',
    password: 'D7DaC<*E*eG',
    appKey: '0vWQuCRGiUX7EPVjQDr0EUAYtc',
    appSecret: 'jcUNPBgbcqEDedNKdvE4G1cAK7D3hCjmJccNPZZBq96QIxxwAMEx',
  );

  DateTime? lastFetched;

  List<Event>? events;

  List<SavedPayment> savedPayments = [];

  DataProvider() {
    initialize();
  }

  initialize() async {
    prefs = await SharedPreferences.getInstance();
    getSavedPayments();
    getEvents();
  }

  listenToUserStream(String uid, Function(KiUser user) onUserChange) {
    log(uid);
    firestore.collection('users').doc(uid).snapshots().listen((event) {
      if (event.data() == null) return;
      onUserChange(KiUser.fromMap(event.data()!, event.id));
    });
  }

  Future<String> savePayment(
      {required String name,
      required String msisdn,
      required String id}) async {
    try {
      SavedPayment savedPayment =
          SavedPayment(name: name, msisdn: msisdn, id: id);
      this.savedPayments.add(savedPayment);
      notifyListeners();
      SharedPreferences prefs = await SharedPreferences.getInstance();
      List<String> savedPayments = prefs.getStringList('savedPayments') ?? [];
      savedPayments.add(savedPayment.toJson());
      prefs.setStringList('savedPayments', savedPayments);
      return 'success';
    } catch (e) {
      rethrow;
    }
  }

  Future<String> getSavedPayments() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      List<String> savedPayments = prefs.getStringList('savedPayments') ?? [];
      List<SavedPayment> payments = [];
      for (var element in savedPayments) {
        payments.add(SavedPayment.fromJson(element));
      }
      this.savedPayments = payments;
      return 'success';
    } catch (e) {
      rethrow;
    }
  }

  Future<String> createUser(
      {required String email,
      required String name,
      required String uid,}) async {
    try {
      final userDoc = await firestore.collection('users').doc(uid).get();
      if (userDoc.exists) {
        return 'exists';
      }
      await firestore.collection('users').doc(uid).set({
        'displayName': name,
        'email': email,
        'role': 'User',
        'uid': uid,
      });
      return 'success';
    } catch (e) {
      rethrow;
    }
  }

  getEvents() async {
    assert(prefs != null);
    try {
      events = [];

      DateTime? lastFetched = prefs!.get('lastFetched') == null
          ? null
          : DateTime.parse(prefs!.get('lastFetched').toString());

      if (lastFetched != null) {
        // ? Get events fromed shared preferences
        List<String> eventStrings = prefs!.getStringList('events') ?? [];
        for (var element in eventStrings) {
          events!.add(Event.fromJson(element));
        }
        log('Events fetched from shared preferences: ${events!.length}');
        // ? Fetch only events that have been added since the last fetch
        firestore
            .collection('events')
            .where('dateCreated', isGreaterThan: lastFetched)
            .where('endDate', isGreaterThan: DateTime.now())
            .get()
            .then((value) {
          for (var element in value.docs) {
            final Event event = Event.fromMap(element.data(), element.id);

            if (events!.where((e) => e.id == event.id).toList().isEmpty) {
              // ? If new event
              events!.add(event);
            } else {
              // ? If old event
              events = events!.where((e) => e.id != event.id).toList();
              events!.add(event);
            }
            // ? Save new events to shared preferences
            eventStrings.add(event.toJson());
          }
          notifyListeners();
          prefs!.setStringList('events', eventStrings);
          prefs!.setString('lastFetched', DateTime.now().toString());
        });
      } else {
        // ? Fetch all events
        firestore
            .collection('events')
            .where('endDate', isGreaterThan: DateTime.now())
            .get()
            .then((value) {
          for (var element in value.docs) {
            events!.add(Event.fromMap(element.data(), element.id));
          }
          notifyListeners();
          // ? Save events to shared preferences
          List<String> eventStrings = [];
          for (var element in events!) {
            String event = element.toJson();
            eventStrings.add(event);
          }
          prefs!.setStringList('events', eventStrings);
          prefs!.setString('lastFetched', DateTime.now().toString());
        });
      }
    } catch (e) {
      log(e.toString());
      return 'Failed to get events';
    }
  }
}
