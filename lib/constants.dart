import 'package:flutter/material.dart';

List<String> topGridLabel = [
  'Send Money',
  'Airtime/Buy Package',
  'Cash In/Out',
  'Zemen GEBEYA',
  'Financial Service With Dashen',
  'Financial Service With CBE',
  'Financial Service with Siinqee',
  'Transfer to Bank',
];

List<String> bottomGridLabel = [
  'Financial Service with Awash',
  'Pay for Merchant',
  'teleEV Charging',
  'Mastercard',
  'ZemenGEBEYA Gena Expo, 2019',
  'AA Traffic Penalty Payment',
  'AATMA Parking Payment',
  'More',
];

// Banner order swapped to match real telebirr: Zemen GEBEYA first, Fayda second
List<Image> carouselImages = const [
  Image(image: AssetImage('images/banner-2.jpg')),
  Image(image: AssetImage('images/banner-1.jpg')),
];
