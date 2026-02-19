import 'package:flutter/material.dart';
import 'package:gallery/core/network/dio_client.dart';
import 'package:gallery/core/theme/app_theme.dart';
import 'package:gallery/home/data/datasources/photo_remote_datasource.dart';
import 'package:gallery/home/data/repositories/photo_repository_impl.dart';
import 'package:gallery/home/domain/repositories/photo_repository.dart';
import 'package:gallery/home/presentation/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final dioClient = DioClient();
  await dioClient.authenticate();

  final datasource = PhotoRemoteDatasource(dioClient);
  final repository = PhotoRepositoryImpl(datasource);

  runApp(MainApp(repository: repository));
}

class MainApp extends StatelessWidget {
  final PhotoRepository repository;

  const MainApp({super.key, required this.repository});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: HomeScreen(repository: repository),
    );
  }
}
