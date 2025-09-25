import 'package:flutter/material.dart';
import 'package:flutter_pract/features/detail_screen.dart';
import 'package:flutter_pract/features/firebase_screen.dart';
import 'package:flutter_pract/navigation/routing_path.dart';
import 'package:go_router/go_router.dart';

final GoRouter router = GoRouter(
  routes: <RouteBase>[
    GoRoute(
      path: RoutingPath.homescreen,
      builder: (BuildContext context, GoRouterState state) {
        // return HomeScreen();
        // return MyHomePage(title: "provider");
        return FirebaseScreen();
      },
      routes: <RouteBase>[
        GoRoute(
          path: RoutingPath.detailscreen,
          builder: (BuildContext context, GoRouterState state) {
            return const DetailsScreen();
          },
        ),
      ],
    ),
  ],
);
