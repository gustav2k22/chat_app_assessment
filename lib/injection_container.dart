import 'package:get_it/get_it.dart';
import '../../features/chat/data/datasources/local_chat_data_source.dart';
import '../../features/chat/data/repositories/chat_repository_impl.dart';
import '../../features/chat/domain/repositories/chat_repository.dart';
import '../../features/chat/presentation/bloc/chat_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // Bloc
  sl.registerFactory(() => ChatBloc(repository: sl()));

  // Repository
  sl.registerLazySingleton<ChatRepository>(() => ChatRepositoryImpl(sl()));

  // Data sources
  sl.registerLazySingleton<LocalChatDataSource>(
    () => LocalChatDataSourceImpl(),
  );
}
