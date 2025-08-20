import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:movies_app/features/authentication/presentaion/views/email_verify.dart';
import 'package:movies_app/features/authentication/presentaion/views/login_view.dart';
import 'package:movies_app/features/authentication/presentaion/views/register_view.dart';
import 'package:movies_app/features/authentication/presentaion/views/welcome_view.dart';
import 'package:movies_app/features/home/persentation/views/chat_bot_view.dart';
import 'package:movies_app/features/home/persentation/views/movie_view.dart';

final GoRouter router = GoRouter(
  routes: <RouteBase>[
    GoRoute(
      path: '/',
      builder: (BuildContext context, GoRouterState state) {
      
      return WelcomeView();
        
      },
      routes: <RouteBase>[
        GoRoute(
          path: '/register',
          builder: (BuildContext context, GoRouterState state) {
            return const RegisterView();
          },
        ),
         GoRoute(
          path: '/login',
          builder: (BuildContext context, GoRouterState state) {
            return const LoginView();
          },
        ),GoRoute(
          path: '/chat_bot',
          builder: (BuildContext context, GoRouterState state) {
            return const ChatBotView();
          },
        ),
        GoRoute(
          path: '/Email_Verify',
          builder: (BuildContext context, GoRouterState state) {
            return const EmailVerify();
          },
        ),
         GoRoute(
          path: '/movie_list',
          builder: (BuildContext context, GoRouterState state) {
            return const MovieView();
          },
        ),
      ],
    ),
  ],
);