import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:apptransaccional/shared/theme/theme.dart';
import 'package:apptransaccional/shared/theme/util.dart';
import 'package:apptransaccional/shared/navigation/app_routes.dart';

// Auth Feature
import 'package:apptransaccional/features/auth/data/remote/firebase_auth_remote_datasource.dart';
import 'package:apptransaccional/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:apptransaccional/features/auth/domain/usecases/login_usecase.dart';
import 'package:apptransaccional/features/auth/domain/usecases/register_usecase.dart';
import 'package:apptransaccional/features/auth/domain/usecases/logout_usecase.dart';
import 'package:apptransaccional/features/auth/presentation/viewmodel/login_viewmodel.dart';
import 'package:apptransaccional/features/auth/presentation/viewmodel/register_viewmodel.dart';

// Tasks Feature
import 'package:apptransaccional/features/tasks/data/remote/firebase_tasks_remote_datasource.dart';
import 'package:apptransaccional/features/tasks/data/repositories/tasks_repository_impl.dart';
import 'package:apptransaccional/features/tasks/domain/usecases/create_task_usecase.dart';
import 'package:apptransaccional/features/tasks/domain/usecases/get_tasks_usecase.dart';
import 'package:apptransaccional/features/tasks/domain/usecases/update_task_usecase.dart';
import 'package:apptransaccional/features/tasks/domain/usecases/delete_task_usecase.dart';
import 'package:apptransaccional/features/tasks/presentation/viewmodel/tasks_viewmodel.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = createTextTheme(context, "Inter", "Inter");
    final theme = MaterialTheme(textTheme);

    // Dependency Injection - Auth
    final authRemoteDataSource = FirebaseAuthRemoteDataSource();
    final authRepository = AuthRepositoryImpl(authRemoteDataSource);
    final loginUseCase = LoginUseCase(authRepository);
    final registerUseCase = RegisterUseCase(authRepository);
    final logoutUseCase = LogoutUseCase(authRepository);

    // Dependency Injection - Tasks
    final tasksRemoteDataSource = FirebaseTasksRemoteDataSource();
    final tasksRepository = TasksRepositoryImpl(tasksRemoteDataSource);
    final getTasksUseCase = GetTasksUseCase(tasksRepository);
    final createTaskUseCase = CreateTaskUseCase(tasksRepository);
    final updateTaskUseCase = UpdateTaskUseCase(tasksRepository);
    final deleteTaskUseCase = DeleteTaskUseCase(tasksRepository);

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => LoginViewModel(loginUseCase),
        ),
        ChangeNotifierProvider(
          create: (_) => RegisterViewModel(registerUseCase),
        ),
        ChangeNotifierProvider(
          create: (_) => TasksViewModel(
            getTasksUseCase: getTasksUseCase,
            createTaskUseCase: createTaskUseCase,
            updateTaskUseCase: updateTaskUseCase,
            deleteTaskUseCase: deleteTaskUseCase,
            logoutUseCase: logoutUseCase,
          ),
        ),
      ],
      child: MaterialApp(
        title: 'App Transaccional',
        debugShowCheckedModeBanner: false,
        useInheritedMediaQuery: true,
        locale: DevicePreview.locale(context),
        builder: DevicePreview.appBuilder,
        theme: theme.light(),
        darkTheme: theme.dark(),
        themeMode: ThemeMode.system,
        initialRoute: AppRoutes.login,
        // Cambiado de 'routes' a 'onGenerateRoute' para permitir el paso de argumentos
        onGenerateRoute: AppRoutes.onGenerateRoute,
      ),
    );
  }
}
