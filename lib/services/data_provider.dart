import 'dart:convert';
import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bkash/flutter_bkash.dart';
import 'package:kichole/data/categories.dart';
import 'package:kichole/models/event.dart';
import 'package:kichole/models/friend.dart';
import 'package:kichole/models/saved_payment.dart';
import 'package:kichole/models/ticket.dart';
import 'package:kichole/models/user.dart';
import 'package:kichole/services/firebase_messaging.dart';
import 'package:kichole/services/location_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DataProvider with ChangeNotifier {
  FirebaseFirestore firestore = FirebaseFirestore.instance;
  SharedPreferences? prefs;

  LocationProvider locationProvider;

  KiUser? user;

  // ! Bkash Live Credentials
  BkashCredentials bkashCredentials = const BkashCredentials(
    username: '01329661013',
    password: 'uLv&4]&RA[e',
    appKey: 'pyIs5enuziuwtQL3jgwhFq8atc',
    appSecret: 'vVZIsEl3Glylh3JF6YAAlLlJ70lGdFwIjeS0Pq2BdC9YSTmxMIyA',
    isSandbox: false,
  );

  // ? Bkash Sandbox Credentials
  // BkashCredentials bkashCredentials = const BkashCredentials(
  //   username: '01770618567',
  //   password: 'D7DaC<*E*eG',
  //   appKey: '0vWQuCRGiUX7EPVjQDr0EUAYtc',
  //   appSecret: 'jcUNPBgbcqEDedNKdvE4G1cAK7D3hCjmJccNPZZBq96QIxxwAMEx',
  // );

  DateTime? lastFetched;

  Map<String, Event>? events;
  Map<String, dynamic>? personalData;

  final List<SavedPayment> savedPayments = [];
  final List<Ticket> ticketCart = [];
  final List<Ticket> tickets = [];
  final List<Friend> friends = [];

  DataProvider({required this.locationProvider}) {
    initialize();
  }

  initialize() async {
    prefs = await SharedPreferences.getInstance();
    // prefs!.clear();
    getSavedFriends();
    await getSavedPayments();
    await fetchEvents();
  }

  listenToUserStream(String uid, Function(KiUser) onUserChange) {
    log(uid);
    firestore.collection('users').doc(uid).snapshots().listen((event) async {
      if (event.data() == null) return;
      user = KiUser.fromMap(event.data()!, event.id);
      friends.add(Friend(
        name: user!.name,
        email: user!.email,
        phone: user!.phone ?? '',
      ));
      prefs = prefs ?? await SharedPreferences.getInstance();
      personalData = prefs!.getString('userData') == null
          ? null
          : jsonDecode(prefs!.getString('userData')!);
      if (personalData == null) {
        final documentSnapshot =
            await firestore.collection('userData').doc(user!.id).get();
        if (documentSnapshot.exists) {
          personalData = documentSnapshot.data();
          prefs!.setString('userData', jsonEncode(personalData));
        } else {
          initializePersonalData();
        }
      } else {
        firestore.collection('userData').doc(user!.id).set(personalData!);
      }
      if (user!.fcmToken != fcmToken) {
        await firestore.collection('users').doc(user!.id).update({
          'fcmToken': fcmToken,
        });
      }
      listenToTickets();
      onUserChange(user!);
    });
  }

  getSavedFriends() async {
    List<String> friends = prefs!.getStringList('friends') ?? [];
    this.friends.clear();
    for (var element in friends) {
      this.friends.add(Friend.fromJson(element));
    }
    notifyListeners();
  }

  bool isLiked(Event event) {
    return user!.wishlistEvents.contains(event.id);
  }

  initializePersonalData() {
    personalData ??= {};
    for (var category in categories) {
      personalData![category] ??= {
        'wishlisted': 0,
        'swiped': 0,
        'clicked': 0,
        'held': 0,
        'purchased': 0,
      };
    }
  }

  savePersonalData() async {
    String jsonData = jsonEncode(personalData);
    prefs!.setString('userData', jsonData);
  }

  Future<String> toggleWishList(Event event) async {
    try {
      if (!isLiked(event)) {
        user!.wishlistEvents.add(event.id);
        personalData![event.category]!['wishlisted'] =
            personalData![event.category]!['wishlisted'] + 1;
        savePersonalData();
        await firestore.collection('users').doc(user!.id).update({
          'wishlistEvents': user!.wishlistEvents,
        });
      } else {
        user!.wishlistEvents.removeWhere((e) => e == event.id);
        await firestore.collection('users').doc(user!.id).update({
          'wishlistEvents': user!.wishlistEvents,
        });
      }
      notifyListeners();
      return 'success';
    } catch (e) {
      log(e.toString());
      return 'Failed to add to wishlist';
    }
  }

  saveClickedEvent(Event event) async {
    personalData![event.category]['clicked'] =
        personalData![event.category]['clicked'] + 1;
    savePersonalData();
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
      this.savedPayments.clear();
      for (var element in savedPayments) {
        this.savedPayments.add(SavedPayment.fromJson(element));
      }
      return 'success';
    } catch (e) {
      rethrow;
    }
  }

  Future<String> createUser(
      {required String email,
      required String name,
      required String uid,
      String? profilePictureURL,
      String? phone}) async {
    try {
      final userDoc = await firestore.collection('users').doc(uid).get();
      if (userDoc.exists) {
        return 'exists';
      }
      await firestore.collection('users').doc(uid).set({
        'uid': uid,
        'role': 'User',
        'email': email,
        'displayName': name,
        'phone': phone,
        'profilePicURL': profilePictureURL,
      });
      return 'success';
    } catch (e) {
      rethrow;
    }
  }

  List<Event> getLikedEvents() {
    List<Event> wish = [];
    for (var id in user!.wishlistEvents) {
      wish.add(events![id]!);
    }
    return wish;
  }

  List<Event> getNearbyEvents(double radius) {
    List<Event> nearby = [];
    for (var event in events!.values) {
      double distance = event.distanceToPointInKm(
              locationProvider.position!.latitude,
              locationProvider.position!.longitude) *
          1000;
      if (distance <= radius) {
        nearby.add(event);
      }
    }
    return nearby;
  }

  fetchEvents() async {
    assert(prefs != null);
    // prefs!.clear();
    try {
      events = {};

      DateTime? lastFetched = prefs!.get('lastFetched') == null
          ? null
          : DateTime.parse(prefs!.get('lastFetched').toString());
      log('Last fetched: $lastFetched');
      if (lastFetched != null) {
        // ? Get events fromed shared preferences
        List<String> eventStrings = prefs!.getStringList('events') ?? [];
        for (var element in eventStrings) {
          Event event = Event.fromJson(element);
          if (event.endDate.isAfter(DateTime.now())) {
            events![event.id] = event;
          }
        }
        log('Events fetched from shared preferences: ${events!.length}');
        // ? Fetch only events that have been added since the last fetch
        await firestore
            .collection('events')
            .where('dateEdited', isGreaterThan: lastFetched)
            .where('endDate', isGreaterThan: DateTime.now())
            .get()
            .then((value) {
          for (var element in value.docs) {
            final Event event = Event.fromMap(element.data(), element.id);
            events![event.id] = event;
          }
          // ? Clean events ended more than 5 days ago

          // ? Save events to shared preferences
          eventStrings = [];
          for (var e in events!.values) {
            eventStrings.add(e.toJson());
          }
          prefs!.setStringList('events', eventStrings);
          prefs!.setString('lastFetched', DateTime.now().toString());
          notifyListeners();
        });
      } else {
        // ? Fetch all events
        await firestore
            .collection('events')
            .where('endDate', isGreaterThan: DateTime.now())
            .get()
            .then((value) {
          for (var element in value.docs) {
            Event event = Event.fromMap(element.data(), element.id);
            events![event.id] = event;
          }
          // ? Save events to shared preferences
          List<String> eventStrings = [];
          for (var e in events!.values) {
            eventStrings.add(e.toJson());
          }
          prefs!.setStringList('events', eventStrings);
          prefs!.setString('lastFetched', DateTime.now().toString());
          notifyListeners();
        });
      }
      getSwipedEventsFromLocalStorage();
    } catch (e) {
      log(e.toString());
      return 'Failed to get events';
    }
  }

  // ? Swiping
  // ? Swiping
  // ? Swiping
  // ? Swiping
  // ? Swiping
  // ? Swiping
  // ? Swiping
  // ? Swiping
  // ? Swiping

  Map<String, Event>? swipedEvents;
  Map<String, Event> rightSwipedEvents = {};
  Map<String, Event>? eventsToSwipe;

  resetSwipedEvents() {
    log('Resetting swiped events');
    eventsToSwipe = Map.from(events!);
    eventsToSwipe!
        .removeWhere((key, value) => rightSwipedEvents.containsKey(key));
    if (eventsToSwipe!.isEmpty) {
      eventsToSwipe = Map.from(events!);
    }
    swipedEvents = {};
    rightSwipedEvents = {};
    prefs!.setStringList('swipedEvents', []);
    prefs!.setStringList('rightSwipedEvents', []);

    notifyListeners();
  }

  getSwipedEventsFromLocalStorage() {
    // prefs!.setStringList('swipedEvents', []);
    List<String> eventStrings = prefs!.getStringList('swipedEvents') ?? [];
    swipedEvents = {};
    for (var element in eventStrings) {
      Event event = Event.fromJson(element);
      swipedEvents![event.id] = event;
    }
    eventsToSwipe = {};
    for (var event in events!.values) {
      if (!swipedEvents!.containsKey(event.id)) {
        eventsToSwipe![event.id] = event;
      }
    }
    notifyListeners();
  }

  swipeEvent(Event event, bool right) async {
    swipedEvents![event.id] = event;
    if (right) {
      rightSwipedEvents[event.id] = event;
      prefs!.setStringList('rightSwipedEvents',
          rightSwipedEvents.values.map((e) => e.toJson()).toList());
    }
    eventsToSwipe!.remove(event.id);
    prefs!.setStringList(
        'swipedEvents', swipedEvents!.values.map((e) => e.toJson()).toList());
    personalData![event.category]!['swiped'] =
        personalData![event.category]!['swiped'] + 1;
    savePersonalData();
    notifyListeners();
  }

  // ? Ticketing
  // ? Ticketing
  // ? Ticketing
  // ? Ticketing
  // ? Ticketing
  // ? Ticketing
  // ? Ticketing
  // ? Ticketing
  // ? Ticketing

  listenToTickets() async {
    firestore
        .collection('tickets')
        .where('uid', isEqualTo: user!.id)
        .where('validity',
            isGreaterThan: DateTime.now().subtract(const Duration(days: 5)))
        .snapshots()
        .listen((event) {
      ticketCart.clear();
      tickets.clear();
      for (var element in event.docs) {
        Ticket ticket = Ticket.fromMap(element.data(), element.id);
        if (!element.data()['isPaidFor']) {
          ticketCart.add(ticket);
        } else {
          tickets.add(ticket);
        }
      }
      notifyListeners();
    });
  }

  Future<Map<String, dynamic>> addTicketToCart(Ticket ticket) async {
    try {
      final result =
          await FirebaseFunctions.instance.httpsCallable('holdTicket').call({
        'uid': user!.id,
        'eventId': ticket.eventId,
        'eventTitle': ticket.eventTitle,
        'milliseconds':
            Timestamp.fromDate(ticket.validity).millisecondsSinceEpoch,
        'ticketType': ticket.ticketType,
        'price': ticket.price,
        'imageUrl': ticket.imageUrl,
        'name': ticket.name,
        'email': ticket.email,
        'phone': ticket.phone,
      });
      if (result.data['status'] == 'success') {
        personalData![events![ticket.eventId]!.category]!['held'] =
            personalData![events![ticket.eventId]!.category]!['held'] + 1;
        savePersonalData();
      }
      log(result.data.toString());
      return result.data;
    } on Exception catch (e) {
      log(e.toString());
      return {'status': 'failed', 'message': 'Failed to hold ticket'};
    }
  }

  Future<Map<String, dynamic>> payForTickets(
    int amount,
    List<Ticket> tickets,
    dynamic response,
  ) async {
    String uid = user!.id;
    List<String> ticketIds = [];
    final trxId = response.trxId;
    final paymentId = response.paymentId;
    for (var ticket in tickets) {
      ticketIds.add(ticket.id!);
      personalData![events![ticket.eventId]!.category]!['purchased'] =
          personalData![events![ticket.eventId]!.category]!['purchased'] + 1;
    }
    savePersonalData();
    try {
      final result =
          await FirebaseFunctions.instance.httpsCallable('payForTickets').call({
        'uid': uid,
        'ticketIds': ticketIds,
        'trxId': trxId,
        'paymentId': paymentId,
        'amount': amount,
        'phone': response.customerMsisdn,
      });
      log(result.data.toString());
      return result.data;
    } on Exception catch (e) {
      log(e.toString());
      return {'status': 'failed', 'message': 'Failed to pay for tickets'};
    }
  }

  int getCartTotal() {
    int total = 0;
    for (var ticket in ticketCart) {
      total += ticket.price;
    }
    return total;
  }

  Future<String> removeTicketFromCart(Ticket ticket) async {
    // * Call cloud function to remove ticket from cart
    try {
      final result = await FirebaseFunctions.instance
          .httpsCallable('removeHeldTicket')
          .call({
        'ticketId': ticket.id,
        'uid': user!.id,
      });
      log(result.data.toString());
      if (result.data['status'] == 'success') {
        ticketCart.removeWhere((element) => element.id == ticket.id);
        notifyListeners();
        return result.data['status'];
      } else {
        return result.data['message'];
      }
    } on Exception catch (e) {
      log(e.toString());
      notifyListeners();
      return 'Failed to remove ticket from cart';
    }
  }

  void addFriend(Friend friend) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> friends = prefs.getStringList('friends') ?? [];
    friends.add(friend.toJson());
    prefs.setStringList('friends', friends);
    this.friends.add(friend);
    notifyListeners();
  }

  void removeFriend(Friend friend) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> friends = prefs.getStringList('friends') ?? [];
    this.friends.removeWhere((element) => element.email == friend.email);
    friends.removeWhere((element) => element == friend.toJson());
    prefs.setStringList('friends', friends);
    notifyListeners();
  }
}
