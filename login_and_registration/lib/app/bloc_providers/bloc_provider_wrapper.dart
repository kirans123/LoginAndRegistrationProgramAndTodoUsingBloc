import 'package:flutter/material.dart';

class BlocProviderWrapper extends StatelessWidget {
  final Widget child;

  const BlocProviderWrapper({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return child;
    // MultiRepositoryProvider(
    // providers: const [
    // RepositoryProvider<AuthRepo>(
    // create: (context) => AuthRepoImpl(),
    // ),
    // ],
    // child:
    // MultiBlocProvider(
    // providers: const [],
    // child:
    // child,
    // ),
    // );
  }
}
