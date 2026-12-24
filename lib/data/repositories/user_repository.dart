import '../../core/network/api_service.dart';
import '../models/user_model.dart';

class UserRepository {
  final ApiService apiService;

  UserRepository({required this.apiService});

  Future<List<UserModel>> getUsers() async {
    try {
      return await apiService.fetchUsers();
    } catch (e) {
      rethrow;
    }
  }
}
